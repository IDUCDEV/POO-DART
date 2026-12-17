import 'dart:io';

import '../../verificacion_comun.dart';
import 'parche.dart' as parche;

Future<void> main() async {
  final Verificacion verificacion = Verificacion('CTOR-01');
  await verificacion.leerRespuesta(Platform.script.resolve('./'));

  verificacion.comprobar('rechaza una edad negativa', () {
    try {
      parche.Edad(-1);
      return false;
    } on ArgumentError {
      return true;
    }
  });
  verificacion.comprobar('rechaza una edad fuera del rango alto', () {
    try {
      parche.Edad(121);
      return false;
    } on ArgumentError {
      return true;
    }
  });
  verificacion.comprobar('acepta una edad válida y conserva el valor', () {
    return parche.Edad(37).valor == 37;
  });

  verificacion.terminar('Caso 06');
}
