import 'package:dart_poo_lab/practicas/solucion_13_async_streams.dart';
import 'package:test/test.dart';

void main() {
  group('Reto 13 - Async y Streams', () {
    test('obtenerNumeroSeguro y duplicarAsync funcionan con await', () async {
      await expectLater(obtenerNumeroSeguro(' 7 '), completion(7));
      await expectLater(duplicarAsync('21'), completion(42));
    });

    test('lanza error de dominio ante entrada inválida', () async {
      await expectLater(
        () => obtenerNumeroSeguro('x'),
        throwsA(isA<EntradaNumeroInvalidaException>()),
      );
    });

    test('cuentaRegresiva emite secuencia completa', () async {
      await expectLater(recolectarCuentaRegresiva(3), completion([3, 2, 1, 0]));
    });
  });
}
