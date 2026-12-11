// Proyecto 05 - Procesador de pedidos concurrente
//
// Esqueleto de partida. La cola con backpressure ya está resuelta.
// Completa `ProcesadorPedidos.procesar` siguiendo `enunciado.md`.
// Necesitarás `Isolate.run` de `dart:isolate`. Debe quedar limpio con
// `dart analyze`.

import 'dart:async';
import 'dart:collection';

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

/// Cola FIFO acotada (ya resuelta). `agregar` espera si está llena.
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

/// Cálculo puro de nivel superior: seguro para enviar a otro isolate.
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

class ProcesadorPedidos {
  const ProcesadorPedidos({this.capacidadCola = 8}) : assert(capacidadCola > 0);

  final int capacidadCola;

  // TODO: crea una ColaConBackpressure<Pedido> con `capacidadCola`,
  // arranca un consumidor FIFO, agrega cada pedido (await: backpressure),
  // cierra la cola y, por cada pedido, calcula su total con
  // `Isolate.run(() => totalCentavos(precios, cantidades))`.
  // Finalmente agrega el Reporte (pedidos, unidades, total y por SKU).
  Future<Reporte> procesar(List<Pedido> pedidos) => throw UnimplementedError();
}
