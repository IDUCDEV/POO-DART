// Proyecto 02 - Checkout e-commerce
//
// Esqueleto de partida. Completa los TODO siguiendo `enunciado.md`.
// Compara con `solucion/checkout.dart`. Debe quedar limpio con `dart analyze`.

import 'dart:async';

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

  Dinero operator *(int factor) => Dinero(centavos * factor, moneda);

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
  Carrito(RepositorioProductos repositorio);

  // TODO: valida el SKU en el repositorio y acumula la cantidad.
  void agregar(String sku, {int cantidad = 1}) => throw UnimplementedError();

  // TODO: descuenta unidades y elimina la línea si llega a cero.
  void quitar(String sku, {int cantidad = 1}) => throw UnimplementedError();

  void vaciar() => throw UnimplementedError();

  int get unidades => throw UnimplementedError();

  List<LineaCarrito> get lineas => throw UnimplementedError();

  // TODO: suma los subtotales de las líneas.
  Dinero subtotal() => throw UnimplementedError();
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

  const DescuentoPorcentaje(this.porcentaje);

  @override
  String get etiqueta => '$porcentaje%';

  // TODO: porcentaje del subtotal.
  @override
  Dinero aplicar(Dinero subtotal) => throw UnimplementedError();
}

class DescuentoFijo implements PoliticaDescuento {
  final Dinero monto;

  const DescuentoFijo(this.monto);

  @override
  String get etiqueta => 'fijo $monto';

  // TODO: aplica el monto sin superar el subtotal.
  @override
  Dinero aplicar(Dinero subtotal) => throw UnimplementedError();
}

sealed class EventoPedido {
  final String pedidoId;

  const EventoPedido({required this.pedidoId});

  String get tipo;

  // TODO: serializa el evento con su discriminador `tipo`.
  Map<String, Object?> toJson() => throw UnimplementedError();

  // TODO: elige la subclase según `tipo` y valida campos.
  static EventoPedido fromJson(Map<String, Object?> json) =>
      throw UnimplementedError();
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
}

class PedidoPagado extends EventoPedido {
  final Dinero total;

  const PedidoPagado({required super.pedidoId, required this.total});

  @override
  String get tipo => 'pagado';
}

class PedidoEnviado extends EventoPedido {
  final String direccion;

  const PedidoEnviado({required super.pedidoId, required this.direccion});

  @override
  String get tipo => 'enviado';
}

class Pedido {
  final String id;
  final List<LineaCarrito> lineas;
  final Dinero subtotal;
  final Dinero descuento;
  final Dinero total;
  String estado = 'creado';

  Pedido({
    required this.id,
    required this.lineas,
    required this.subtotal,
    required this.descuento,
    required this.total,
  });

  // TODO: solo permite creado -> pagado.
  void marcarPagado() => throw UnimplementedError();

  // TODO: solo permite pagado -> enviado.
  void marcarEnviado() => throw UnimplementedError();
}

class ServicioCheckout {
  ServicioCheckout(
    RepositorioProductos repositorio, {
    PoliticaDescuento politica = const SinDescuento(),
  });

  // TODO: expón un Stream<EventoPedido> broadcast.
  Stream<EventoPedido> get eventos => throw UnimplementedError();

  // TODO: valida carrito, calcula totales, crea el pedido y emite PedidoCreado.
  Pedido crearPedido(Carrito carrito) => throw UnimplementedError();

  // TODO: cambia el estado y emite PedidoPagado.
  void pagar(Pedido pedido) => throw UnimplementedError();

  // TODO: valida la dirección, cambia el estado y emite PedidoEnviado.
  void enviar(Pedido pedido, String direccion) => throw UnimplementedError();

  Future<void> cerrar() => throw UnimplementedError();
}
