import 'package:dart_poo_lab/practicas/solucion_20_testing.dart';
import 'package:test/test.dart';

class RepositorioFake implements RepositorioProductos {
  final Map<String, Producto> _datos;
  int consultas = 0;

  RepositorioFake(this._datos);

  @override
  Producto? buscarPorId(String id) {
    consultas++;
    return _datos[id];
  }
}

void main() {
  group('Reto 20 - Testing y dobles de prueba', () {
    late RepositorioFake repositorio;
    late ServicioCarrito carrito;

    setUp(() {
      // Arrange común
      repositorio = RepositorioFake(<String, Producto>{
        'p1': const Producto(id: 'p1', nombre: 'Teclado', precioCentavos: 1000),
        'p2': const Producto(id: 'p2', nombre: 'Mouse', precioCentavos: 500),
      });
      carrito = ServicioCarrito(repositorio);
    });

    tearDown(() {
      repositorio.consultas = 0;
    });

    test('acumula unidades y calcula el total', () {
      // Act
      carrito.agregar('p1', cantidad: 2);
      carrito.agregar('p2');

      // Assert
      expect(carrito.unidades, equals(3));
      expect(carrito.totalCentavos(), equals(2500));
      expect(carrito.lineas, equals(<String, int>{'p1': 2, 'p2': 1}));
    });

    test('el fake registra consultas como spy', () {
      // Act
      carrito.agregar('p1');
      carrito.totalCentavos();

      // Assert
      expect(repositorio.consultas, greaterThanOrEqualTo(2));
    });

    test('rechaza cantidades no positivas', () {
      // Act & Assert
      expect(
        () => carrito.agregar('p1', cantidad: 0),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('rechaza productos inexistentes', () {
      // Act & Assert
      expect(
        () => carrito.agregar('no-existe'),
        throwsA(isA<ProductoNoEncontradoException>()),
      );
    });

    test('total de carrito vacío lanza excepción de dominio', () {
      // Act & Assert
      expect(() => carrito.totalCentavos(), throwsA(isA<CarritoVacioException>()));
    });

    test('lineas es inmutable y vaciar limpia el carrito', () {
      // Arrange
      carrito.agregar('p1');

      // Act & Assert
      expect(
        () => carrito.lineas['p2'] = 1,
        throwsA(isA<UnsupportedError>()),
      );
      carrito.vaciar();
      expect(carrito.unidades, equals(0));
    });
  });
}
