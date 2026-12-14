class Producto {
  final String sku;
  final String nombre;
  final int stock;

  const Producto(
      {required this.sku, required this.nombre, required this.stock});

  Producto conStock(int nuevoStock) {
    if (nuevoStock < 0) {
      throw ArgumentError.value(
        nuevoStock,
        'nuevoStock',
        'no puede ser negativo',
      );
    }
    return Producto(sku: sku, nombre: nombre, stock: nuevoStock);
  }

  @override
  String toString() => '$sku ($nombre): $stock';
}

abstract interface class RepositorioInventario {
  Producto? buscar(String sku);

  void guardar(Producto producto);

  List<Producto> todos();
}

class RepositorioInventarioEnMemoria implements RepositorioInventario {
  final Map<String, Producto> _datos = <String, Producto>{};
  int busquedas = 0;
  int guardados = 0;

  @override
  Producto? buscar(String sku) {
    busquedas++;
    return _datos[sku];
  }

  @override
  void guardar(Producto producto) {
    guardados++;
    _datos[producto.sku] = producto;
  }

  @override
  List<Producto> todos() => List<Producto>.unmodifiable(_datos.values);
}

class ServicioInventario {
  final RepositorioInventario _repositorio;

  const ServicioInventario(this._repositorio);

  Producto registrarEntrada({
    required String sku,
    required String nombre,
    required int cantidad,
  }) {
    _validarCantidad(cantidad);
    final actual = _repositorio.buscar(sku);
    final producto = actual == null
        ? Producto(sku: sku, nombre: nombre, stock: cantidad)
        : actual.conStock(actual.stock + cantidad);
    _repositorio.guardar(producto);
    return producto;
  }

  Producto registrarSalida({required String sku, required int cantidad}) {
    _validarCantidad(cantidad);
    final actual = _repositorio.buscar(sku);
    if (actual == null) {
      throw StateError('No existe el producto $sku');
    }
    if (actual.stock < cantidad) {
      throw StateError('Stock insuficiente para $sku');
    }
    final producto = actual.conStock(actual.stock - cantidad);
    _repositorio.guardar(producto);
    return producto;
  }

  List<Producto> conStockBajo(int umbral) => _repositorio
      .todos()
      .where((producto) => producto.stock <= umbral)
      .toList(growable: false);

  void _validarCantidad(int cantidad) {
    if (cantidad <= 0) {
      throw ArgumentError.value(cantidad, 'cantidad', 'debe ser positiva');
    }
  }
}
