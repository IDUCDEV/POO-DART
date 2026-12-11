import 'dart:async';
import 'dart:collection';
import 'dart:isolate';

class Dinero implements Comparable<Dinero> {
  final int centavos;
  final String moneda;

  const Dinero(this.centavos, this.moneda);

  factory Dinero.desde(double cantidad, String moneda) =>
      Dinero((cantidad * 100).round(), moneda);

  Dinero operator +(Dinero otro) {
    _validarMoneda(otro);
    return Dinero(centavos + otro.centavos, moneda);
  }

  Dinero operator *(int factor) => Dinero(centavos * factor, moneda);

  @override
  int compareTo(Dinero otro) => centavos.compareTo(otro.centavos);

  @override
  bool operator ==(Object other) =>
      other is Dinero && other.centavos == centavos && other.moneda == moneda;

  @override
  int get hashCode => Object.hash(centavos, moneda);

  void _validarMoneda(Dinero otro) {
    if (otro.moneda != moneda) {
      throw ArgumentError('Monedas distintas: $moneda y ${otro.moneda}');
    }
  }

  @override
  String toString() => '${(centavos / 100).toStringAsFixed(2)} $moneda';
}

class LineaPedido {
  final String sku;
  final int cantidad;
  final Dinero precioUnitario;

  LineaPedido({
    required this.sku,
    required this.cantidad,
    required this.precioUnitario,
  }) {
    if (sku.trim().isEmpty) {
      throw ArgumentError.value(sku, 'sku', 'No puede estar vacío');
    }
    if (cantidad <= 0) {
      throw ArgumentError.value(cantidad, 'cantidad', 'Debe ser positiva');
    }
    if (precioUnitario.centavos < 0) {
      throw ArgumentError.value(
        precioUnitario.centavos,
        'precioUnitario',
        'No puede ser negativo',
      );
    }
  }

  int get subtotalCentavos => precioUnitario.centavos * cantidad;
}

class Pedido {
  final String id;
  final List<LineaPedido> lineas;

  Pedido({required this.id, required List<LineaPedido> lineas})
      : lineas = List<LineaPedido>.unmodifiable(lineas) {
    if (id.trim().isEmpty) {
      throw ArgumentError.value(id, 'id', 'No puede estar vacío');
    }
    if (lineas.isEmpty) {
      throw ArgumentError.value(lineas, 'lineas', 'El pedido no tiene líneas');
    }
  }

  int get unidades =>
      lineas.fold<int>(0, (acumulado, linea) => acumulado + linea.cantidad);
}

/// Cola FIFO acotada: `agregar` espera cuando está llena (backpressure) y
/// `tomar` espera cuando está vacía. `cerrar` despierta a los consumidores.
class ColaConBackpressure<T> {
  ColaConBackpressure(this.capacidad) {
    if (capacidad <= 0) {
      throw ArgumentError.value(capacidad, 'capacidad', 'Debe ser positiva');
    }
  }

  final int capacidad;
  final Queue<T> _items = Queue<T>();
  final List<Completer<void>> _esperandoEspacio = <Completer<void>>[];
  final List<Completer<void>> _esperandoItem = <Completer<void>>[];
  bool _cerrada = false;

  int get longitud => _items.length;

  bool get cerrada => _cerrada;

  Future<void> agregar(T item) async {
    if (_cerrada) {
      throw StateError('La cola está cerrada');
    }
    while (_items.length >= capacidad) {
      if (_cerrada) {
        throw StateError('La cola está cerrada');
      }
      final espera = Completer<void>();
      _esperandoEspacio.add(espera);
      await espera.future;
    }
    _items.add(item);
    if (_esperandoItem.isNotEmpty) {
      _esperandoItem.removeAt(0).complete();
    }
  }

  Future<T?> tomar() async {
    while (_items.isEmpty) {
      if (_cerrada) {
        return null;
      }
      final espera = Completer<void>();
      _esperandoItem.add(espera);
      await espera.future;
    }
    final item = _items.removeFirst();
    if (_esperandoEspacio.isNotEmpty) {
      _esperandoEspacio.removeAt(0).complete();
    }
    return item;
  }

  void cerrar() {
    if (_cerrada) {
      return;
    }
    _cerrada = true;
    for (final espera in _esperandoItem) {
      if (!espera.isCompleted) {
        espera.complete();
      }
    }
    _esperandoItem.clear();
    for (final espera in _esperandoEspacio) {
      if (!espera.isCompleted) {
        espera.complete();
      }
    }
    _esperandoEspacio.clear();
  }
}

class Reporte {
  Reporte({
    required this.pedidos,
    required this.unidades,
    required this.total,
    required Map<String, int> unidadesPorSku,
  }) : unidadesPorSku = Map<String, int>.unmodifiable(unidadesPorSku) {
    if (pedidos < 0 || unidades < 0) {
      throw ArgumentError('Los contadores no pueden ser negativos');
    }
  }

  final int pedidos;
  final int unidades;
  final Dinero total;
  final Map<String, int> unidadesPorSku;

  Map<String, Object?> toJson() => <String, Object?>{
        'pedidos': pedidos,
        'unidades': unidades,
        'total': total.centavos,
        'moneda': total.moneda,
        'unidadesPorSku': unidadesPorSku,
      };

  @override
  String toString() =>
      'Reporte(pedidos: $pedidos, unidades: $unidades, total: $total)';
}

/// Cálculo puro y de nivel superior: es seguro enviarlo a otro isolate.
int totalCentavos(List<int> precios, List<int> cantidades) {
  if (precios.length != cantidades.length) {
    throw ArgumentError('precios y cantidades deben tener la misma longitud');
  }
  var total = 0;
  for (var i = 0; i < precios.length; i++) {
    total += precios[i] * cantidades[i];
  }
  return total;
}

/// Procesa pedidos con una cola acotada y delega el cálculo en isolates.
class ProcesadorPedidos {
  const ProcesadorPedidos({this.capacidadCola = 8}) : assert(capacidadCola > 0);

  final int capacidadCola;

  Future<Reporte> procesar(List<Pedido> pedidos) async {
    final cola = ColaConBackpressure<Pedido>(capacidadCola);
    final consumidor = _consumir(cola);
    for (final pedido in pedidos) {
      await cola.agregar(pedido);
    }
    cola.cerrar();
    final totales = await consumidor;
    return _construirReporte(pedidos, totales);
  }

  Future<List<Dinero>> _consumir(ColaConBackpressure<Pedido> cola) async {
    final totales = <Dinero>[];
    while (true) {
      final pedido = await cola.tomar();
      if (pedido == null) {
        break;
      }
      final precios = pedido.lineas
          .map((linea) => linea.precioUnitario.centavos)
          .toList(growable: false);
      final cantidades =
          pedido.lineas.map((linea) => linea.cantidad).toList(growable: false);
      final centavos =
          await Isolate.run(() => totalCentavos(precios, cantidades));
      totales.add(Dinero(centavos, 'EUR'));
    }
    return totales;
  }

  Reporte _construirReporte(List<Pedido> pedidos, List<Dinero> totales) {
    var unidades = 0;
    final porSku = <String, int>{};
    for (final pedido in pedidos) {
      for (final linea in pedido.lineas) {
        unidades += linea.cantidad;
        porSku.update(
          linea.sku,
          (actual) => actual + linea.cantidad,
          ifAbsent: () => linea.cantidad,
        );
      }
    }
    final totalCentavosReporte = totales.fold<int>(
      0,
      (acumulado, total) => acumulado + total.centavos,
    );
    return Reporte(
      pedidos: pedidos.length,
      unidades: unidades,
      total: Dinero(totalCentavosReporte, 'EUR'),
      unidadesPorSku: porSku,
    );
  }
}
