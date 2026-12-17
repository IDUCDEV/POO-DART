import 'dart:async';
import 'dart:io';

import '../../verificacion_comun.dart';
import 'parche.dart' as parche;

Future<void> main() async {
  final Verificacion verificacion = Verificacion('STREAM-01');
  await verificacion.leerRespuesta(Platform.script.resolve('./'));

  verificacion.comprobar('detener libera la suscripción de la fuente', () {
    final StreamController<int> controlador = StreamController<int>.broadcast();
    final parche.Monitor monitor = parche.Monitor();
    monitor.iniciar(controlador.stream);
    monitor.detener();
    return !controlador.hasListener;
  });
  verificacion.comprobar('detener es seguro si no hay suscripción activa', () {
    final parche.Monitor monitor = parche.Monitor();
    monitor.detener();
    return true;
  });

  verificacion.terminar('Caso 04');
}
