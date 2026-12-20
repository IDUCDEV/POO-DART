// Reto 08 - Generics y Colecciones
// Escribe aquí tu solución. Ejecútala con:
// dart run practicas/08-generics-y-colecciones/intento.dart

// 1) Clase base Articulo
class Articulo {
  final String id;
  final String nombre;
  final double precio;
  final int cantidad;

  const Articulo({
    required this.id,
    required this.nombre,
    required this.precio,
    required this.cantidad,
  });
}

// 2) Producto como implementación concreta
class Producto extends Articulo {
  const Producto({
    required super.id,
    required super.nombre,
    required super.precio,
    required super.cantidad,
  });
}

// 3) Inventario genérico
class Inventario<T extends Articulo> {
  // TODO: almacenamiento interno

  void agregar(T item) {
    // TODO
    throw UnimplementedError();
  }

  T? obtenerPorId(String id) {
    // TODO
    throw UnimplementedError();
  }

  List<T> listar() {
    // TODO
    throw UnimplementedError();
  }

  List<T> filtrarPorNombre(String consulta) {
    // TODO
    throw UnimplementedError();
  }

  double valorTotal() {
    // TODO: usar fold
    throw UnimplementedError();
  }
}

// 4) Utilitaria: nombres en mayúsculas usando map
List<String> nombresEnMayusculas(List<Articulo> items) {
  // TODO
  throw UnimplementedError();
}

void main() {
  final inventario = Inventario<Producto>();
  inventario.agregar(const Producto(id: 'p1', nombre: 'Teclado', precio: 30, cantidad: 2));
  inventario.agregar(const Producto(id: 'p2', nombre: 'Mouse', precio: 15, cantidad: 3));
  inventario.agregar(const Producto(id: 'p3', nombre: 'Monitor', precio: 200, cantidad: 1));

  final encontrados = inventario.filtrarPorNombre('mo');
  print('Encontrados: ${nombresEnMayusculas(encontrados)}');
  print('Valor total: ${inventario.valorTotal()}');
  print('Por id p1: ${inventario.obtenerPorId('p1')?.nombre}');
}
