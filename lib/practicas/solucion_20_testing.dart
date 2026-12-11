class Producto {
  final String id;
  final String nombre;
  final int precioCentavos;

  const Producto({
    required this.id,
    required this.nombre,
    required this.precioCentavos,
  });
}

abstract interface class RepositorioProductos {
  Producto? buscarPorId(String id);
}

class ProductoNoEncontradoException implements Exception {
  final String id;

  const ProductoNoEncontradoException(this.id);

  @override
  String toString() => 'ProductoNoEncontradoException: $id';
}

class CarritoVacioException implements Exception {
  const CarritoVacioException();

  @override
  String toString() => 'CarritoVacioException';
}

class ServicioCarrito {
  final RepositorioProductos _repositorio;
  final Map<String, int> _lineas = <String, int>{};

  ServicioCarrito(this._repositorio);

  void agregar(String productoId, {int cantidad = 1}) {
    if (cantidad <= 0) {
      throw ArgumentError.value(cantidad, 'cantidad', 'Debe ser mayor que cero');
    }
    if (_repositorio.buscarPorId(productoId) == null) {
      throw ProductoNoEncontradoException(productoId);
    }
    _lineas.update(
      productoId,
      (actual) => actual + cantidad,
      ifAbsent: () => cantidad,
    );
  }

  Map<String, int> get lineas => Map<String, int>.unmodifiable(_lineas);

  int get unidades => _lineas.values.fold<int>(0, (a, b) => a + b);

  int totalCentavos() {
    if (_lineas.isEmpty) {
      throw const CarritoVacioException();
    }
    var total = 0;
    for (final entrada in _lineas.entries) {
      final producto = _repositorio.buscarPorId(entrada.key);
      if (producto == null) {
        throw ProductoNoEncontradoException(entrada.key);
      }
      total += producto.precioCentavos * entrada.value;
    }
    return total;
  }

  void vaciar() => _lineas.clear();
}
