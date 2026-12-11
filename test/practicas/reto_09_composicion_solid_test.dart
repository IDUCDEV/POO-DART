import 'package:dart_poo_lab/practicas/solucion_09_composicion_solid.dart';
import 'package:test/test.dart';

void main() {
  group('Reto 09 - Composición y SOLID', () {
    test('aplica política de descuento por composición', () {
      final notificador = NotificadorMemoria();
      final service = CheckoutService(
        motorPrecios: MotorPrecios(const DescuentoPorcentaje(10)),
        notificador: notificador,
      );

      final total = service.procesar(100);

      expect(total, 90);
      expect(notificador.mensajes.single, contains('90.00'));
    });

    test('permite cambiar política sin modificar el servicio y evita negativos', () {
      final notificador = NotificadorMemoria();
      final service = CheckoutService(
        motorPrecios: MotorPrecios(const DescuentoFijo(50)),
        notificador: notificador,
      );

      expect(service.procesar(40), 0);
      expect(service.procesar(80), 30);
    });
  });
}
