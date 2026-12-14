class ConfiguracionPedido {
  final String cliente;
  final List<String> productos;
  final int descuentoPorcentaje;
  final bool envioExpress;

  const ConfiguracionPedido({
    required this.cliente,
    required this.productos,
    required this.descuentoPorcentaje,
    required this.envioExpress,
  });
}

class ConfiguracionPedidoBuilder {
  String? _cliente;
  final List<String> _productos = <String>[];
  int _descuento = 0;
  bool _express = false;

  ConfiguracionPedidoBuilder cliente(String cliente) {
    _cliente = cliente;
    return this;
  }

  ConfiguracionPedidoBuilder producto(String producto) {
    _productos.add(producto);
    return this;
  }

  ConfiguracionPedidoBuilder descuento(int porcentaje) {
    if (porcentaje < 0 || porcentaje > 100) {
      throw ArgumentError.value(
          porcentaje, 'porcentaje', 'debe estar en 0..100');
    }
    _descuento = porcentaje;
    return this;
  }

  ConfiguracionPedidoBuilder conEnvioExpress() {
    _express = true;
    return this;
  }

  ConfiguracionPedido build() {
    final cliente = _cliente;
    if (cliente == null || cliente.isEmpty) {
      throw StateError('Falta el cliente');
    }
    if (_productos.isEmpty) {
      throw StateError('Falta al menos un producto');
    }
    return ConfiguracionPedido(
      cliente: cliente,
      productos: List<String>.unmodifiable(_productos),
      descuentoPorcentaje: _descuento,
      envioExpress: _express,
    );
  }
}

abstract interface class Precio {
  int calcular(ConfiguracionPedido configuracion);
}

class PrecioBase implements Precio {
  const PrecioBase();

  @override
  int calcular(ConfiguracionPedido configuracion) =>
      configuracion.productos.length * 1000;
}

class PrecioConDescuento implements Precio {
  final Precio _interno;
  final int _porcentaje;

  const PrecioConDescuento(this._interno, this._porcentaje);

  @override
  int calcular(ConfiguracionPedido configuracion) =>
      _interno.calcular(configuracion) * (100 - _porcentaje) ~/ 100;
}

class PrecioConEnvioExpress implements Precio {
  final Precio _interno;

  const PrecioConEnvioExpress(this._interno);

  @override
  int calcular(ConfiguracionPedido configuracion) =>
      _interno.calcular(configuracion) + (configuracion.envioExpress ? 500 : 0);
}

class ProveedorLegacy {
  const ProveedorLegacy();

  int obtenerPrecioBaseCentavos() => 1800;
}

class AdaptadorProveedorLegacy implements Precio {
  final ProveedorLegacy _proveedor;

  const AdaptadorProveedorLegacy(this._proveedor);

  @override
  int calcular(ConfiguracionPedido configuracion) =>
      _proveedor.obtenerPrecioBaseCentavos();
}

class Carrito {
  final List<String> _productos = <String>[];

  List<String> get productos => List<String>.unmodifiable(_productos);

  void agregar(String producto) => _productos.add(producto);

  void quitarUltimo() {
    if (_productos.isNotEmpty) {
      _productos.removeLast();
    }
  }
}

abstract interface class Command {
  void ejecutar();

  void deshacer();
}

class AgregarProductoCommand implements Command {
  final Carrito _carrito;
  final String _producto;

  const AgregarProductoCommand(this._carrito, this._producto);

  @override
  void ejecutar() => _carrito.agregar(_producto);

  @override
  void deshacer() => _carrito.quitarUltimo();
}

void main() {
  final configuracion = ConfiguracionPedidoBuilder()
      .cliente('Ada')
      .producto('Teclado')
      .producto('Ratón')
      .descuento(10)
      .conEnvioExpress()
      .build();

  final conDecoradores = PrecioConEnvioExpress(
    PrecioConDescuento(const PrecioBase(), configuracion.descuentoPorcentaje),
  );
  print('precio con decoradores: ${conDecoradores.calcular(configuracion)}');

  final legacy = AdaptadorProveedorLegacy(const ProveedorLegacy());
  print('precio adaptado: ${legacy.calcular(configuracion)}');

  final carrito = Carrito();
  final comando = AgregarProductoCommand(carrito, 'Monitor');
  comando.ejecutar();
  print('carrito tras ejecutar: ${carrito.productos}');
  comando.deshacer();
  print('carrito tras deshacer: ${carrito.productos}');

  try {
    ConfiguracionPedidoBuilder().build();
  } on StateError catch (error) {
    print('el builder validó al final: $error');
  }
}
