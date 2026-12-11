import 'dart:async';
import 'dart:convert';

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

  Dinero operator -(Dinero otro) {
    _validarMoneda(otro);
    final diferencia = centavos - otro.centavos;
    return Dinero(diferencia < 0 ? 0 : diferencia, moneda);
  }

  Dinero operator *(int factor) {
    if (factor < 0) {
      throw ArgumentError.value(factor, 'factor', 'No puede ser negativo');
    }
    return Dinero(centavos * factor, moneda);
  }

  bool get esCero => centavos == 0;

  void _validarMoneda(Dinero otro) {
    if (otro.moneda != moneda) {
      throw ArgumentError('Monedas distintas: $moneda y ${otro.moneda}');
    }
  }

  @override
  int compareTo(Dinero otro) => centavos.compareTo(otro.centavos);

  @override
  bool operator ==(Object other) =>
      other is Dinero && other.centavos == centavos && other.moneda == moneda;

  @override
  int get hashCode => Object.hash(centavos, moneda);

  @override
  String toString() => '${(centavos / 100).toStringAsFixed(2)} $moneda';
}

class Producto {
  final String sku;
  final String nombre;
  final Dinero precio;

  const Producto(
      {required this.sku, required this.nombre, required this.precio});
}

abstract interface class RepositorioProductos {
  Producto? buscarPorSku(String sku);
}

class ProductoNoEncontradoException implements Exception {
  final String sku;

  const ProductoNoEncontradoException(this.sku);

  @override
  String toString() => 'ProductoNoEncontradoException: $sku';
}

class CarritoVacioException implements Exception {
  const CarritoVacioException();

  @override
  String toString() => 'CarritoVacioException';
}

class EstadoPedidoInvalidoException implements Exception {
  final String mensaje;

  const EstadoPedidoInvalidoException(this.mensaje);

  @override
  String toString() => 'EstadoPedidoInvalidoException: $mensaje';
}

class LineaCarrito {
  final Producto producto;
  final int cantidad;

  const LineaCarrito({required this.producto, required this.cantidad});

  Dinero get subtotal => producto.precio * cantidad;
}

class Carrito {
  final RepositorioProductos _repositorio;
  final Map<String, int> _cantidades = <String, int>{};

  Carrito(this._repositorio);

  void agregar(String sku, {int cantidad = 1}) {
    if (cantidad <= 0) {
      throw ArgumentError.value(
          cantidad, 'cantidad', 'Debe ser mayor que cero');
    }
    if (_repositorio.buscarPorSku(sku) == null) {
      throw ProductoNoEncontradoException(sku);
    }
    _cantidades.update(
      sku,
      (actual) => actual + cantidad,
      ifAbsent: () => cantidad,
    );
  }

  void quitar(String sku, {int cantidad = 1}) {
    final actual = _cantidades[sku];
    if (actual == null) {
      return;
    }
    final restante = actual - cantidad;
    if (restante <= 0) {
      _cantidades.remove(sku);
    } else {
      _cantidades[sku] = restante;
    }
  }

  void vaciar() => _cantidades.clear();

  int get unidades => _cantidades.values.fold<int>(0, (a, b) => a + b);

  List<LineaCarrito> get lineas => _cantidades.entries
      .map(
        (entrada) => LineaCarrito(
          producto: _repositorio.buscarPorSku(entrada.key)!,
          cantidad: entrada.value,
        ),
      )
      .toList(growable: false);

  Dinero subtotal() => lineas.fold<Dinero>(
        const Dinero(0, 'EUR'),
        (acumulado, linea) => acumulado + linea.subtotal,
      );
}

abstract interface class PoliticaDescuento {
  String get etiqueta;

  Dinero aplicar(Dinero subtotal);
}

class SinDescuento implements PoliticaDescuento {
  const SinDescuento();

  @override
  String get etiqueta => 'sin descuento';

  @override
  Dinero aplicar(Dinero subtotal) => const Dinero(0, 'EUR');
}

class DescuentoPorcentaje implements PoliticaDescuento {
  final int porcentaje;

  const DescuentoPorcentaje(this.porcentaje)
      : assert(porcentaje >= 0 && porcentaje <= 100);

  @override
  String get etiqueta => '$porcentaje%';

  @override
  Dinero aplicar(Dinero subtotal) =>
      Dinero(subtotal.centavos * porcentaje ~/ 100, subtotal.moneda);
}

class DescuentoFijo implements PoliticaDescuento {
  final Dinero monto;

  const DescuentoFijo(this.monto);

  @override
  String get etiqueta => 'fijo $monto';

  @override
  Dinero aplicar(Dinero subtotal) =>
      monto.compareTo(subtotal) > 0 ? subtotal : monto;
}

sealed class EventoPedido {
  final String pedidoId;

  const EventoPedido({required this.pedidoId});

  String get tipo;

  Map<String, Object?> toJson();

  String toJsonTexto() => jsonEncode(toJson());

  static EventoPedido fromJson(Map<String, Object?> json) {
    final pedidoId = json['pedidoId'];
    if (pedidoId is! String || pedidoId.isEmpty) {
      throw const FormatException('pedidoId inválido');
    }
    return switch (json['tipo']) {
      'creado' => PedidoCreado.fromJson(json),
      'pagado' => PedidoPagado.fromJson(json),
      'enviado' => PedidoEnviado.fromJson(json),
      final Object? otro =>
        throw FormatException('Tipo de evento desconocido: $otro'),
    };
  }
}

class PedidoCreado extends EventoPedido {
  final int unidades;
  final Dinero total;

  const PedidoCreado({
    required super.pedidoId,
    required this.unidades,
    required this.total,
  });

  @override
  String get tipo => 'creado';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
        'tipo': tipo,
        'pedidoId': pedidoId,
        'unidades': unidades,
        'total': total.centavos,
        'moneda': total.moneda,
      };

  factory PedidoCreado.fromJson(Map<String, Object?> json) {
    final unidades = json['unidades'];
    final total = json['total'];
    final moneda = json['moneda'];
    if (unidades is! int || unidades <= 0) {
      throw const FormatException('unidades inválidas');
    }
    if (total is! int || total < 0 || moneda is! String) {
      throw const FormatException('total inválido');
    }
    return PedidoCreado(
      pedidoId: json['pedidoId']! as String,
      unidades: unidades,
      total: Dinero(total, moneda),
    );
  }
}

class PedidoPagado extends EventoPedido {
  final Dinero total;

  const PedidoPagado({required super.pedidoId, required this.total});

  @override
  String get tipo => 'pagado';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
        'tipo': tipo,
        'pedidoId': pedidoId,
        'total': total.centavos,
        'moneda': total.moneda,
      };

  factory PedidoPagado.fromJson(Map<String, Object?> json) {
    final total = json['total'];
    final moneda = json['moneda'];
    if (total is! int || total < 0 || moneda is! String) {
      throw const FormatException('total inválido');
    }
    return PedidoPagado(
      pedidoId: json['pedidoId']! as String,
      total: Dinero(total, moneda),
    );
  }
}

class PedidoEnviado extends EventoPedido {
  final String direccion;

  const PedidoEnviado({required super.pedidoId, required this.direccion});

  @override
  String get tipo => 'enviado';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
        'tipo': tipo,
        'pedidoId': pedidoId,
        'direccion': direccion,
      };

  factory PedidoEnviado.fromJson(Map<String, Object?> json) {
    final direccion = json['direccion'];
    if (direccion is! String || direccion.isEmpty) {
      throw const FormatException('direccion inválida');
    }
    return PedidoEnviado(
      pedidoId: json['pedidoId']! as String,
      direccion: direccion,
    );
  }
}

class Pedido {
  final String id;
  final List<LineaCarrito> lineas;
  final Dinero subtotal;
  final Dinero descuento;
  final Dinero total;
  String _estado = 'creado';

  Pedido({
    required this.id,
    required this.lineas,
    required this.subtotal,
    required this.descuento,
    required this.total,
  });

  String get estado => _estado;

  void marcarPagado() {
    if (_estado != 'creado') {
      throw EstadoPedidoInvalidoException(
          'No se puede pagar un pedido $_estado');
    }
    _estado = 'pagado';
  }

  void marcarEnviado() {
    if (_estado != 'pagado') {
      throw EstadoPedidoInvalidoException(
          'No se puede enviar un pedido $_estado');
    }
    _estado = 'enviado';
  }
}

class ServicioCheckout {
  final RepositorioProductos _repositorio;
  final PoliticaDescuento _politica;
  final StreamController<EventoPedido> _controlador =
      StreamController<EventoPedido>.broadcast();
  int _secuencia = 0;

  ServicioCheckout(
    this._repositorio, {
    PoliticaDescuento politica = const SinDescuento(),
  }) : _politica = politica;

  Stream<EventoPedido> get eventos => _controlador.stream;

  Pedido crearPedido(Carrito carrito) {
    if (carrito.unidades == 0) {
      throw const CarritoVacioException();
    }
    final lineas = carrito.lineas.map((linea) {
      final producto = _repositorio.buscarPorSku(linea.producto.sku);
      if (producto == null) {
        throw ProductoNoEncontradoException(linea.producto.sku);
      }
      return LineaCarrito(producto: producto, cantidad: linea.cantidad);
    }).toList(growable: false);
    final subtotal = lineas.fold<Dinero>(
      const Dinero(0, 'EUR'),
      (acumulado, linea) => acumulado + linea.subtotal,
    );
    final descuento = _politica.aplicar(subtotal);
    final pedido = Pedido(
      id: 'PED-${++_secuencia}',
      lineas: lineas,
      subtotal: subtotal,
      descuento: descuento,
      total: subtotal - descuento,
    );
    _controlador.add(
      PedidoCreado(
        pedidoId: pedido.id,
        unidades: carrito.unidades,
        total: pedido.total,
      ),
    );
    return pedido;
  }

  void pagar(Pedido pedido) {
    pedido.marcarPagado();
    _controlador.add(PedidoPagado(pedidoId: pedido.id, total: pedido.total));
  }

  void enviar(Pedido pedido, String direccion) {
    if (direccion.trim().isEmpty) {
      throw ArgumentError.value(direccion, 'direccion', 'No puede estar vacía');
    }
    pedido.marcarEnviado();
    _controlador.add(PedidoEnviado(pedidoId: pedido.id, direccion: direccion));
  }

  Future<void> cerrar() => _controlador.close();
}
