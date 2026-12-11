abstract class CanalNotificacion {
  String nombre;
  CanalNotificacion(this.nombre);
  String enviar(String mensaje);
}

class EmailCanal extends CanalNotificacion {
  EmailCanal() : super('email');
  @override
  String enviar(String mensaje) => 'EMAIL: $mensaje';
}

class SmsCanal extends CanalNotificacion {
  SmsCanal() : super('sms');
  @override
  String enviar(String mensaje) => 'SMS: $mensaje';
}

class CanalFactory {
  static CanalNotificacion crear(String tipo) {
    switch (tipo) {
      case 'email':
        return EmailCanal();
      case 'sms':
        return SmsCanal();
      default:
        throw ArgumentError('Canal no soportado: $tipo');
    }
  }
}

abstract class EstrategiaPrecio {
  double calcular(double subtotal);
}

class PrecioNormal implements EstrategiaPrecio {
  @override
  double calcular(double subtotal) => subtotal;
}

class PrecioConDescuento implements EstrategiaPrecio {
  final double porcentaje;
  const PrecioConDescuento(this.porcentaje);

  @override
  double calcular(double subtotal) => subtotal * (1 - porcentaje / 100);
}

abstract class ObservadorPedido {
  void actualizar(String evento);
}

class BitacoraObservador implements ObservadorPedido {
  final List<String> eventos = [];
  @override
  void actualizar(String evento) {
    eventos.add(evento);
  }
}

class PedidoObservable {
  final List<ObservadorPedido> _observadores = [];
  String estado = 'nuevo';

  void suscribir(ObservadorPedido observador) {
    _observadores.add(observador);
  }

  void cambiarEstado(String nuevoEstado) {
    estado = nuevoEstado;
    for (final obs in _observadores) {
      obs.actualizar('estado:$nuevoEstado');
    }
  }
}

class PedidoService {
  final EstrategiaPrecio estrategia;
  final PedidoObservable pedido;
  final CanalNotificacion canal;

  PedidoService({
    required this.estrategia,
    required this.pedido,
    required this.canal,
  });

  String procesar(double subtotal) {
    final total = estrategia.calcular(subtotal);
    pedido.cambiarEstado('procesado');
    return canal.enviar('Pedido ${pedido.estado} por $total');
  }
}
