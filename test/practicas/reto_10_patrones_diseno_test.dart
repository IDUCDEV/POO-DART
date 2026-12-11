import 'package:dart_poo_lab/practicas/solucion_10_patrones_diseno.dart';
import 'package:test/test.dart';

void main() {
  group('Reto 10 - Patrones de diseño', () {
    test('factory crea canales y falla con tipo desconocido', () {
      expect(CanalFactory.crear('email').enviar('hola'), 'EMAIL: hola');
      expect(CanalFactory.crear('sms').enviar('hola'), 'SMS: hola');
      expect(() => CanalFactory.crear('push'), throwsArgumentError);
    });

    test('strategy y observer se integran en el servicio', () {
      final bitacora = BitacoraObservador();
      final pedido = PedidoObservable()..suscribir(bitacora);
      final service = PedidoService(
        estrategia: const PrecioConDescuento(25),
        pedido: pedido,
        canal: CanalFactory.crear('email'),
      );

      final resultado = service.procesar(200);

      expect(resultado, contains('150.0'));
      expect(pedido.estado, 'procesado');
      expect(bitacora.eventos, ['estado:procesado']);
    });
  });
}
