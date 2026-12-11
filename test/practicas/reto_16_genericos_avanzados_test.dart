import 'package:dart_poo_lab/practicas/solucion_16_genericos_avanzados.dart';
import 'package:test/test.dart';

Producto _producto(String id, {double precio = 10}) =>
    Producto(id: id, nombre: 'Producto $id', precio: precio);

void main() {
  group('Reto 16 - Genéricos avanzados', () {
    late Repositorio<Producto> repositorio;

    setUp(() {
      repositorio = Repositorio<Producto>();
    });

    test('agrega, busca y elimina entidades', () {
      // Arrange
      final producto = _producto('p1');

      // Act
      repositorio.agregar(producto);
      final cantidadTrasAgregar = repositorio.cantidad;
      final encontrado = repositorio.buscar('p1');
      final eliminado = repositorio.eliminar('p1');

      // Assert
      expect(cantidadTrasAgregar, equals(1));
      expect(encontrado, same(producto));
      expect(eliminado, same(producto));
      expect(repositorio.buscar('p1'), isNull);
      expect(repositorio.cantidad, equals(0));
    });

    test('rechaza identificadores duplicados', () {
      // Arrange
      repositorio.agregar(_producto('p1'));

      // Act & Assert
      expect(() => repositorio.agregar(_producto('p1')), throwsA(isA<ArgumentError>()));
    });

    test('filtra y mapea conservando tipos', () {
      // Arrange
      repositorio.agregar(_producto('p1', precio: 10));
      repositorio.agregar(_producto('p2', precio: 50));

      // Act
      final baratos = repositorio.filtrar((producto) => producto.precio < 30);
      final nombres = repositorio.mapear((producto) => producto.nombre);

      // Assert
      expect(baratos, hasLength(1));
      expect(baratos.single.id, equals('p1'));
      expect(nombres, equals(<String>['Producto p1', 'Producto p2']));
      expect(repositorio.todos, isA<List<Producto>>());
    });

    test('foldResultado resuelve éxito y fallo', () {
      // Arrange
      const Resultado<int> ok = Exito<int>(7);
      const Resultado<int> error = Fallo<int>('sin stock');

      // Act
      final textoOk = foldResultado<int, String>(
        ok,
        exito: (valor) => 'OK $valor',
        fallo: (mensaje) => 'Error $mensaje',
      );
      final textoError = foldResultado<int, String>(
        error,
        exito: (valor) => 'OK $valor',
        fallo: (mensaje) => 'Error $mensaje',
      );

      // Assert
      expect(textoOk, equals('OK 7'));
      expect(textoError, equals('Error sin stock'));
    });

    test('agruparPor agrupa por clave', () {
      // Act
      final grupos = agruparPor<int, bool>(
        <int>[1, 2, 3, 4],
        (numero) => numero.isEven,
      );

      // Assert
      expect(grupos[true], equals(<int>[2, 4]));
      expect(grupos[false], equals(<int>[1, 3]));
    });

    test('la covarianza falla al mutar con un tipo incompatible', () {
      // Act & Assert
      expect(laCovarianzaFallaAlMutear(), isTrue);
    });
  });
}
