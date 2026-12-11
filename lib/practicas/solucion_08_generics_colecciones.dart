abstract class Articulo {
  String get id;
  String get nombre;
  double get precio;
  int get cantidad;
}

class Producto implements Articulo {
  @override
  final String id;
  @override
  final String nombre;
  @override
  final double precio;
  @override
  final int cantidad;

  const Producto({
    required this.id,
    required this.nombre,
    required this.precio,
    required this.cantidad,
  });
}

class Inventario<T extends Articulo> {
  final Map<String, T> _items = {};

  void agregar(T item) {
    _items[item.id] = item;
  }

  T? obtenerPorId(String id) => _items[id];

  List<T> listar() => List.unmodifiable(_items.values);

  List<T> filtrarPorNombre(String consulta) {
    final q = consulta.toLowerCase();
    return _items.values
        .where((item) => item.nombre.toLowerCase().contains(q))
        .toList();
  }

  double valorTotal() => _items.values.fold<double>(
        0,
        (acum, item) => acum + (item.precio * item.cantidad),
      );
}

List<String> nombresEnMayusculas(Iterable<Articulo> articulos) =>
    articulos.map((a) => a.nombre.toUpperCase()).toList();
