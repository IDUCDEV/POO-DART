abstract class ReglaPrecio {
  double aplicar(double subtotal);
}

class SinDescuento implements ReglaPrecio {
  @override
  double aplicar(double subtotal) => subtotal;
}

class DescuentoPorcentaje implements ReglaPrecio {
  final double porcentaje;
  DescuentoPorcentaje(this.porcentaje);

  @override
  double aplicar(double subtotal) => subtotal * (1 - porcentaje / 100);
}

class CalculadoraPrecio {
  final ReglaPrecio regla;
  const CalculadoraPrecio(this.regla);

  double calcular(double subtotal) => regla.aplicar(subtotal);
}

abstract class Notificador {
  void enviar(String mensaje);
}

class NotificadorConsola implements Notificador {
  @override
  void enviar(String mensaje) => print('[NOTIF] $mensaje');
}

class ServicioCheckout {
  final CalculadoraPrecio calculadora;
  final Notificador notificador;

  const ServicioCheckout({required this.calculadora, required this.notificador});

  double checkout(double subtotal) {
    final total = calculadora.calcular(subtotal);
    notificador.enviar('Total calculado: $total');
    return total;
  }
}

void main() {
  final servicio = ServicioCheckout(
    calculadora: CalculadoraPrecio(DescuentoPorcentaje(10)),
    notificador: NotificadorConsola(),
  );
  servicio.checkout(100);
}
