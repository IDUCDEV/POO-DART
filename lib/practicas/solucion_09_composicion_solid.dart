abstract class PoliticaDescuento {
  double aplicar(double subtotal);
}

class SinDescuento implements PoliticaDescuento {
  @override
  double aplicar(double subtotal) => subtotal;
}

class DescuentoFijo implements PoliticaDescuento {
  final double monto;

  const DescuentoFijo(this.monto);

  @override
  double aplicar(double subtotal) {
    final total = subtotal - monto;
    return total < 0 ? 0 : total;
  }
}

class DescuentoPorcentaje implements PoliticaDescuento {
  final double porcentaje;

  const DescuentoPorcentaje(this.porcentaje);

  @override
  double aplicar(double subtotal) => subtotal * (1 - (porcentaje / 100));
}

class MotorPrecios {
  final PoliticaDescuento politica;

  const MotorPrecios(this.politica);

  double calcularTotal(double subtotal) => politica.aplicar(subtotal);
}

abstract class CanalNotificacion {
  void enviar(String mensaje);
}

class NotificadorMemoria implements CanalNotificacion {
  final List<String> mensajes = [];

  @override
  void enviar(String mensaje) {
    mensajes.add(mensaje);
  }
}

class CheckoutService {
  final MotorPrecios motorPrecios;
  final CanalNotificacion notificador;

  const CheckoutService({
    required this.motorPrecios,
    required this.notificador,
  });

  double procesar(double subtotal) {
    final total = motorPrecios.calcularTotal(subtotal);
    notificador.enviar('Total: ${total.toStringAsFixed(2)}');
    return total;
  }
}
