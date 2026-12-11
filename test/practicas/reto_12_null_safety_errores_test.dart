import 'package:dart_poo_lab/practicas/solucion_12_null_safety_errores.dart';
import 'package:test/test.dart';

void main() {
  group('Reto 12 - Null safety y errores', () {
    test('parsearEdad acepta valores válidos y rechaza inválidos', () {
      expect(parsearEdad(' 30 '), 30);
      expect(() => parsearEdad(null), throwsA(isA<EntradaInvalidaException>()));
      expect(() => parsearEdad('abc'), throwsA(isA<EntradaInvalidaException>()));
      expect(() => parsearEdad('-1'), throwsA(isA<EntradaInvalidaException>()));
    });

    test('normalizarAlias y crearUsuarioSeguro manejan null safety', () {
      final usuario = crearUsuarioSeguro(nombre: ' Ana ', edadTexto: '20', alias: '  DEV  ');

      expect(normalizarAlias(null), 'invitado');
      expect(normalizarAlias('  Hola Mundo  '), 'hola mundo');
      expect(usuario.nombre, 'Ana');
      expect(usuario.alias, 'dev');
      expect(usuario.resumen, 'dev(20)');
    });
  });
}
