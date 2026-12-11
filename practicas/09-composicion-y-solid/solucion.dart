import 'package:dart_poo_lab/practicas/solucion_09_composicion_solid.dart';

void main() {
  final notificador = NotificadorMemoria();
  final checkout = CheckoutService(
    motorPrecios: MotorPrecios(const DescuentoPorcentaje(15)),
    notificador: notificador,
  );

  final total = checkout.procesar(200);
  print('Total final: $total');

  final checkoutPromo = CheckoutService(
    motorPrecios: MotorPrecios(const DescuentoFijo(50)),
    notificador: notificador,
  );
  print('Total promo: ${checkoutPromo.procesar(40)}');
  print('Mensajes: ${notificador.mensajes}');
}
