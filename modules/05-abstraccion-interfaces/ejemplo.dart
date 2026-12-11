abstract class Notificable {
  void enviar(String mensaje);
}

abstract class CanalNotificacion implements Notificable {
  final String destino;

  CanalNotificacion(this.destino);

  String formatear(String mensaje) => '[$destino] $mensaje';

  @override
  void enviar(String mensaje); // contrato: cada canal define el "como"
}

class EmailNotificacion extends CanalNotificacion {
  EmailNotificacion(String destino) : super(destino);

  @override
  void enviar(String mensaje) {
    final cuerpo = formatear(mensaje);
    print('EMAIL enviado a $cuerpo');
  }
}

class SmsNotificacion extends CanalNotificacion {
  SmsNotificacion(String destino) : super(destino);

  @override
  void enviar(String mensaje) {
    final cuerpo = formatear(mensaje);
    print('SMS enviado a $cuerpo');
  }
}

void notificarUsuario(Notificable canal, String mensaje) {
  // Abstraccion: depende del contrato, no de la implementacion concreta
  canal.enviar(mensaje);
}

void main() {
  final List<Notificable> canales = [
    EmailNotificacion('ana@mail.com'),
    SmsNotificacion('+54-11-5555-0000'),
  ];

  for (final canal in canales) {
    notificarUsuario(canal, 'Tu reporte de POO esta listo.');
  }
}
