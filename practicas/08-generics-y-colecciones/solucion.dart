import 'package:dart_poo_lab/practicas/solucion_08_generics_colecciones.dart';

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
