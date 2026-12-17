import 'dart:io';

import '../../verificacion_comun.dart';
import 'parche.dart' as parche;

Future<void> main() async {
  final Verificacion verificacion = Verificacion('RELOJ-01');
  await verificacion.leerRespuesta(Platform.script.resolve('./'));

  final DateTime inicio = DateTime(2000);
  final parche.Campania campania = parche.campaniaPara(inicio);
  verificacion.comprobar('la campaña empieza en la fecha recibida', () {
    return campania.activaEn(inicio);
  });
  verificacion.comprobar('la campaña sigue activa al final del plazo recibido', () {
    return campania.activaEn(inicio.add(const Duration(days: 1)));
  });
  verificacion.comprobar('la campaña termina después del plazo recibido', () {
    return !campania.activaEn(
      inicio.add(const Duration(days: 1, seconds: 1)),
    );
  });

  verificacion.terminar('Caso 03');
}
