import 'package:dart_poo_lab/practicas/solucion_21_extension_types.dart';
import 'package:test/test.dart';

void main() {
  group('Reto 21 - Extension types y seguridad de tipos', () {
    test('UserId recorta espacios y detecta valores numéricos', () {
      // Act
      final id = UserId.parse('  42  ');

      // Assert
      expect(id.value, equals('42'));
      expect(id.esNumerico, isTrue);
      expect(UserId.parse('abc').esNumerico, isFalse);
    });

    test('UserId rechaza identificadores vacíos', () {
      // Act & Assert
      expect(() => UserId.parse('   '), throwsA(isA<ArgumentError>()));
    });

    test('Email normaliza a minúsculas y expone el dominio', () {
      // Act
      final email = Email.parse('  Ana@Example.COM ');

      // Assert
      expect(email.value, equals('ana@example.com'));
      expect(email.dominio, equals('example.com'));
    });

    test('Email rechaza correos inválidos', () {
      // Act & Assert
      expect(() => Email.parse('sin-arroba'), throwsA(isA<ArgumentError>()));
      expect(() => Email.parse('@dominio.com'), throwsA(isA<ArgumentError>()));
      expect(() => Email.parse('usuario@sinpunto'), throwsA(isA<ArgumentError>()));
    });

    test('describirUsuario acepta UserId', () {
      // Act
      final texto = describirUsuario(UserId.parse('7'));

      // Assert
      expect(texto, equals('usuario 7'));
    });
  });
}
