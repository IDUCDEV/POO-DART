import 'dart:io';

import '../../verificacion_comun.dart';
import 'parche.dart' as parche;

Future<void> main() async {
  final Verificacion verificacion = Verificacion('NULL-01');
  await verificacion.leerRespuesta(Platform.script.resolve('./'));

  verificacion.comprobar('sin apodo devuelve un texto de reserva', () {
    return parche.Perfil(null).mostrar() == '(sin apodo)';
  });
  verificacion.comprobar('con apodo conserva la transformación', () {
    return parche.Perfil('ada').mostrar() == 'ADA';
  });

  verificacion.terminar('Caso 08');
}
