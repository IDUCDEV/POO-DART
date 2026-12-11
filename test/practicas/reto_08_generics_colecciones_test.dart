import 'package:dart_poo_lab/practicas/solucion_08_generics_colecciones.dart';
import 'package:test/test.dart';

void main() {
  group('Reto 08 - Generics y Colecciones', () {
    test('inventario agrega, busca y filtra por nombre', () {
      final inventario = Inventario<Producto>();
      inventario.agregar(const Producto(id: 'p1', nombre: 'Teclado', precio: 30, cantidad: 2));
      inventario.agregar(const Producto(id: 'p2', nombre: 'Mouse', precio: 15, cantidad: 3));

      expect(inventario.obtenerPorId('p1')?.nombre, 'Teclado');
      expect(inventario.filtrarPorNombre('mo').map((e) => e.id), ['p2']);
    });

    test('calcula valor total y transforma nombres con iterables', () {
      final items = [
        const Producto(id: 'p1', nombre: 'Teclado', precio: 30, cantidad: 2),
        const Producto(id: 'p2', nombre: 'Mouse', precio: 15, cantidad: 3),
      ];
      final inventario = Inventario<Producto>();
      for (final item in items) {
        inventario.agregar(item);
      }

      expect(inventario.valorTotal(), 105);
      expect(nombresEnMayusculas(items), ['TECLADO', 'MOUSE']);
    });
  });
}
