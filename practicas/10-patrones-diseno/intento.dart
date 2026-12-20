// Reto 10 - Patrones de diseño (Factory, Strategy, Observer)
// Escribe aquí tu solución. Ejecútala con:
// dart run practicas/10-patrones-diseno/intento.dart

// 1) Factory de canales
abstract class CanalNotificacion {
  String nombre;
  CanalNotificacion(this.nombre);
  String enviar(String mensaje);
}

class EmailCanal extends CanalNotificacion {
  EmailCanal() : super('email');
  @override
  String enviar(String mensaje) => throw UnimplementedError();
}

class SmsCanal extends CanalNotificacion {
  SmsCanal() : super('sms');
  @override
  String enviar(String mensaje) => throw UnimplementedError();
}

class CanalFactory {
  static CanalNotificacion crear(String tipo) {
    // TODO: 'email' / 'sms', error ante desconocido
    throw UnimplementedError();
  }
}

// 2) Strategy de precio
abstract class EstrategiaPrecio {
  double calcular(double subtotal);
}

class PrecioNormal implements EstrategiaPrecio {
  const PrecioNormal();
  @override
  double calcular(double subtotal) => throw UnimplementedError();
}

class PrecioConDescuento implements EstrategiaPrecio {
  final double porcentaje;
  const PrecioConDescuento(this.porcentaje);
  @override
  double calcular(double subtotal) => throw UnimplementedError();
}

// 3) Observer de pedido
abstract class ObservadorPedido {
  void alCambiarEstado(String estado);
}

class BitacoraObservador implements ObservadorPedido {
  final List<String> eventos = [];
  @override
  void alCambiarEstado(String estado) {
    // TODO
    throw UnimplementedError();
  }
}

class PedidoObservable {
  final List<ObservadorPedido> _observadores = [];
  String _estado = 'creado';
  String get estado => _estado;

  void suscribir(ObservadorPedido obs) {
    // TODO
  }

  void cambiarEstado(String nuevo) {
    // TODO: cambiar y notificar
    throw UnimplementedError();
  }
}

// 4) Servicio que usa factory + strategy + observer
class PedidoService {
  final EstrategiaPrecio estrategia;
  final PedidoObservable pedido;
  final CanalNotificacion canal;

  PedidoService({required this.estrategia, required this.pedido, required this.canal});

  String procesar(double subtotal) {
    // TODO: calcular total, cambiar estado, enviar notificación
    throw UnimplementedError();
  }
}

void main() {
  final bitacora = BitacoraObservador();
  final pedido = PedidoObservable()..suscribir(bitacora);
  final servicio = PedidoService(
    estrategia: const PrecioConDescuento(20),
    pedido: pedido,
    canal: CanalFactory.crear('email'),
  );

  print(servicio.procesar(100));
  print('Eventos: ${bitacora.eventos}');
  print('Canal sms: ${CanalFactory.crear('sms').enviar('Hola')}');
}
