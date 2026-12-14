import 'package:dart_poo_lab/practicas/solucion_24_errores_invariantes.dart';
import 'package:test/test.dart';

String? mensajeDeFallo<T>(Resultado<T> resultado) => switch (resultado) {
      Ok<T>() => null,
      Fallo<T>(:final mensaje) => mensaje,
    };

void main() {
  group('Reto 24 - Errores como valores e invariantes', () {
    group('Email', () {
      test('normaliza un email válido', () {
        final resultado = Email.parse('  ADA@Example.COM ');

        expect(resultado, isA<Ok<Email>>());
        if (resultado case Ok<Email>(:final valor)) {
          expect(valor.valor, 'ada@example.com');
        } else {
          fail('Se esperaba un Ok<Email>');
        }
      });

      test('devuelve Fallo con un email inválido', () {
        final resultado = Email.parse('sin-arroba');

        expect(resultado, isA<Fallo<Email>>());
        expect(mensajeDeFallo(resultado), isNotNull);
      });

      test('dos emails equivalentes son iguales', () {
        final a = Email.parse('ada@example.com');
        final b = Email.parse(' ADA@example.com ');

        expect(a, isA<Ok<Email>>());
        expect(b, isA<Ok<Email>>());
        if (a case Ok<Email>(valor: final valorA)) {
          if (b case Ok<Email>(valor: final valorB)) {
            expect(valorA, valorB);
            return;
          }
        }
        fail('Se esperaban dos Ok<Email>');
      });
    });

    group('Edad', () {
      test('acepta edades dentro del rango', () {
        expect(Edad.parse(0), isA<Ok<Edad>>());
        expect(Edad.parse(120), isA<Ok<Edad>>());
      });

      test('rechaza edades fuera del rango', () {
        expect(Edad.parse(-1), isA<Fallo<Edad>>());
        expect(Edad.parse(121), isA<Fallo<Edad>>());
      });
    });

    group('RegistrarUsuario', () {
      test('registra un usuario con datos válidos', () {
        final resultado = RegistrarUsuario().registrar(
          email: 'ada@example.com',
          edad: 36,
        );

        expect(resultado, isA<Ok<Usuario>>());
        if (resultado case Ok<Usuario>(:final valor)) {
          expect(valor.email.valor, 'ada@example.com');
          expect(valor.edad.valor, 36);
        } else {
          fail('Se esperaba un Ok<Usuario>');
        }
      });

      test('propaga el fallo del email', () {
        final resultado = RegistrarUsuario().registrar(
          email: 'sin-arroba',
          edad: 36,
        );

        expect(resultado, isA<Fallo<Usuario>>());
      });

      test('propaga el fallo de la edad', () {
        final resultado = RegistrarUsuario().registrar(
          email: 'ada@example.com',
          edad: 200,
        );

        expect(resultado, isA<Fallo<Usuario>>());
      });
    });
  });
}
