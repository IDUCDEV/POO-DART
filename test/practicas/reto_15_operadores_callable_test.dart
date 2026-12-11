import 'package:dart_poo_lab/practicas/solucion_15_operadores_callable.dart';
import 'package:test/test.dart';

void main() {
  group('Reto 15 - Operadores y clases callable', () {
    test('normaliza numerador y denominador', () {
      // Act & Assert
      expect(Fraccion(2, 4), equals(Fraccion(1, 2)));
      expect(Fraccion(2, 4).toString(), equals('1/2'));
      expect(Fraccion(1, -2).toString(), equals('-1/2'));
    });

    test('rechaza denominador cero', () {
      // Act & Assert
      expect(() => Fraccion(1, 0), throwsA(isA<ArgumentError>()));
    });

    test('operadores aritméticos', () {
      // Act & Assert
      expect(Fraccion(1, 2) + Fraccion(1, 3), equals(Fraccion(5, 6)));
      expect(Fraccion(3, 4) - Fraccion(1, 4), equals(Fraccion(1, 2)));
      expect(Fraccion(3, 4) * Fraccion(2, 3), equals(Fraccion(1, 2)));
    });

    test('comparaciones y compareTo', () {
      // Act & Assert
      expect(Fraccion(1, 2) < Fraccion(2, 3), isTrue);
      expect(Fraccion(2, 3) > Fraccion(1, 2), isTrue);
      expect(Fraccion(1, 2) <= Fraccion(1, 2), isTrue);
      expect(Fraccion(1, 2) >= Fraccion(1, 2), isTrue);
      expect(Fraccion(1, 2).compareTo(Fraccion(2, 3)), isNegative);
    });

    test('operador [] y call()', () {
      // Arrange
      final fraccion = Fraccion(1, 4);

      // Act & Assert
      expect(fraccion[0], equals(1));
      expect(fraccion[1], equals(4));
      expect(fraccion(), equals(0.25));
      expect(() => fraccion[2], throwsA(isA<RangeError>()));
    });

    test('igualdad y hash coherentes', () {
      // Arrange
      final a = Fraccion(2, 4);
      final b = Fraccion(1, 2);

      // Act & Assert
      expect(a, equals(b));
      expect(a.hashCode, equals(b.hashCode));
      expect(a, isNot(equals(Fraccion(1, 3))));
    });
  });
}
