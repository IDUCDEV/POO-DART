import 'package:dart_poo_lab/practicas/solucion_14_igualdad_inmutabilidad.dart';
import 'package:test/test.dart';

void main() {
  group('Reto 14 - Igualdad, inmutabilidad y value objects', () {
    test('Dinero implementa igualdad estructural y hash consistente', () {
      // Arrange
      final a = Dinero.desde(15.0, 'USD');
      final b = Dinero.desde(15.0, 'USD');
      final c = Dinero.desde(16.0, 'USD');

      // Act & Assert
      expect(a, equals(b));
      expect(a.hashCode, equals(b.hashCode));
      expect(a, isNot(equals(c)));
    });

    test('Set deduplica instancias equivalentes y Map las usa como clave', () {
      // Arrange
      final unicos = <Dinero>{
        Dinero.desde(15.0, 'USD'),
        Dinero.desde(15.0, 'USD'),
      };
      final precios = <Dinero, String>{Dinero.desde(15.0, 'USD'): 'quince'};

      // Act & Assert
      expect(unicos, hasLength(1));
      expect(precios[Dinero.desde(15.0, 'USD')], equals('quince'));
    });

    test('suma y orden respetan la moneda', () {
      // Arrange
      final total = Dinero.desde(10.0, 'USD') + Dinero.desde(5.5, 'USD');
      final ordenados = <Dinero>[
        Dinero.desde(20.0, 'USD'),
        Dinero.desde(5.0, 'USD'),
      ]..sort();

      // Act & Assert
      expect(total, equals(Dinero.desde(15.5, 'USD')));
      expect(
        ordenados,
        equals(<Dinero>[Dinero.desde(5.0, 'USD'), Dinero.desde(20.0, 'USD')]),
      );
      expect(
        () => Dinero.desde(1.0, 'USD') + Dinero.desde(1.0, 'EUR'),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('copyWith no muta el original', () {
      // Arrange
      final original = Dinero.desde(10.0, 'USD');

      // Act
      final copia = original.copyWith(centavos: 2500);

      // Assert
      expect(original, equals(Dinero.desde(10.0, 'USD')));
      expect(copia, equals(Dinero.desde(25.0, 'USD')));
    });

    test('Direccion es inmutable e igual por valor', () {
      // Arrange
      final a = Direccion(
        calle: 'Calle 1',
        ciudad: 'Ciudad',
        etiquetas: <String>['casa'],
      );
      final b = Direccion(
        calle: 'Calle 1',
        ciudad: 'Ciudad',
        etiquetas: <String>['casa'],
      );

      // Act
      final copia = a.copyWith(ciudad: 'Otra');

      // Assert
      expect(a, equals(b));
      expect(a.hashCode, equals(b.hashCode));
      expect(() => a.etiquetas.add('trabajo'), throwsA(isA<UnsupportedError>()));
      expect(a.ciudad, equals('Ciudad'));
      expect(copia.ciudad, equals('Otra'));
    });
  });
}
