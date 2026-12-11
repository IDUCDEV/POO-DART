import 'package:dart_poo_lab/practicas/solucion_17_streams_avanzados.dart';
import 'package:test/test.dart';

void main() {
  group('Reto 17 - Streams avanzados', () {
    test('buscar emite coincidencias en orden', () async {
      // Arrange
      final buscador = Buscador(<String>['Dart', 'Flutter', 'Dart SDK']);

      // Act & Assert
      await expectLater(
        buscador.buscar('dart'),
        emitsInOrder(<String>['Dart', 'Dart SDK']),
      );
    });

    test('buscar rechaza consultas vacías', () async {
      // Arrange
      final buscador = Buscador(<String>['Dart']);

      // Act & Assert
      await expectLater(
        buscador.buscar('   '),
        emitsError(isA<ArgumentError>()),
      );
    });

    test('resultadosPorLote agrupa por tamaño', () async {
      // Arrange
      final buscador = Buscador(<String>['Dart', 'Dart SDK', 'Dart VM']);

      // Act & Assert
      await expectLater(
        buscador.resultadosPorLote('dart', tamano: 2),
        emitsInOrder(<Matcher>[
          equals(<String>['Dart', 'Dart SDK']),
          equals(<String>['Dart VM']),
        ]),
      );
    });

    test('cargarTodo conserva el orden de los resultados', () async {
      // Act
      final resultados = await cargarTodo<int>(<Future<int>>[
        Future<int>.value(1),
        Future<int>.delayed(const Duration(milliseconds: 5), () => 2),
        Future<int>.value(3),
      ]);

      // Assert
      expect(resultados, equals(<int>[1, 2, 3]));
    });

    test('duplicar y expandirPares transforman el stream', () async {
      // Act
      final duplicados =
          await duplicar(Stream<int>.fromIterable(<int>[1, 2, 3])).toList();
      final expandidos =
          await expandirPares(Stream<int>.fromIterable(<int>[1, 2])).toList();

      // Assert
      expect(duplicados, equals(<int>[2, 4, 6]));
      expect(expandidos, equals(<int>[1, 1, 2, 2]));
    });

    test('recuperarConMenosUno convierte el error en -1', () async {
      // Act & Assert
      await expectLater(
        recuperarConMenosUno(enterosConError()),
        emitsInOrder(<Object>[1, 2, -1, emitsDone]),
      );
    });

    test('primerEvento resuelve con el primer valor', () async {
      // Act
      final valor = await primerEvento(
        Stream<String>.fromIterable(<String>['primero', 'segundo']),
      );

      // Assert
      expect(valor, equals('primero'));
    });

    test('primerEvento falla si el stream termina vacío', () async {
      // Act & Assert
      await expectLater(
        primerEvento(Stream<String>.empty()),
        throwsA(isA<StateError>()),
      );
    });

    test('cargarConTimeout devuelve el valor cuando llega a tiempo', () async {
      // Act
      final valor = await cargarConTimeout(
        Future<int>.value(9),
        const Duration(milliseconds: 100),
      );

      // Assert
      expect(valor, equals(9));
    });
  });
}
