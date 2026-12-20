// Reto 09 - Composición y SOLID
// Escribe aquí tu solución. Ejecútala con:
// dart run practicas/09-composicion-y-solid/intento.dart

// 1) Contrato de descuento + implementaciones
abstract class PoliticaDescuento {
  double aplicar(double subtotal);
}

class SinDescuento implements PoliticaDescuento {
  const SinDescuento();
  @override
  double aplicar(double subtotal) => throw UnimplementedError();
}

class DescuentoFijo implements PoliticaDescuento {
  final double monto;
  const DescuentoFijo(this.monto);
  @override
  double aplicar(double subtotal) => throw UnimplementedError();
}

class DescuentoPorcentaje implements PoliticaDescuento {
  final double porcentaje;
  const DescuentoPorcentaje(this.porcentaje);
  @override
  double aplicar(double subtotal) => throw UnimplementedError();
}

// 2) MotorPrecios depende de la abstracción (DIP)
class MotorPrecios {
  final PoliticaDescuento politica;
  const MotorPrecios(this.politica);

  double calcularTotal(double subtotal) {
    // TODO: aplicar política, nunca negativo
    throw UnimplementedError();
  }
}

// 3) CanalNotificacion + implementación que acumule mensajes
abstract class CanalNotificacion {
  void enviar(String mensaje);
}

class NotificadorMemoria implements CanalNotificacion {
  final List<String> mensajes = [];

  @override
  void enviar(String mensaje) {
    // TODO
    throw UnimplementedError();
  }
}

// 4) CheckoutService compone MotorPrecios + CanalNotificacion
class CheckoutService {
  final MotorPrecios motorPrecios;
  final CanalNotificacion notificador;

  CheckoutService({required this.motorPrecios, required this.notificador});

  double procesar(double subtotal) {
    // TODO: calcular total y notificar
    throw UnimplementedError();
  }
}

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
