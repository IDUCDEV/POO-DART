abstract class ItemInventario {
  String get id;
  String get nombre;
  double get precio;
  int get cantidad;
}

class Producto implements ItemInventario {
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

class RepositorioInventario<T extends ItemInventario> {
  final Map<String, T> _items = {};

  void agregar(T item) => _items[item.id] = item;

  T? buscarPorId(String id) => _items[id];

  List<T> filtrar(bool Function(T item) condicion) =>
      _items.values.where(condicion).toList();

  double valorTotal() => _items.values.fold<double>(
        0,
        (acum, item) => acum + (item.precio * item.cantidad),
      );
}

void main() {
  final repo = RepositorioInventario<Producto>();
  repo.agregar(const Producto(id: 'p1', nombre: 'Teclado', precio: 30, cantidad: 2));
  repo.agregar(const Producto(id: 'p2', nombre: 'Mouse', precio: 15, cantidad: 3));
  repo.agregar(const Producto(id: 'p3', nombre: 'Monitor', precio: 200, cantidad: 1));

  final caros = repo.filtrar((p) => p.precio >= 30).map((p) => p.nombre).toList();
  final total = repo.valorTotal();

  print('Caros: $caros');
  print('Valor total: $total');
  print('Buscar p2: ${repo.buscarPorId('p2')?.nombre}');
}
