import 'dart:io';

import '../../verificacion_comun.dart';
import 'parche.dart' as parche;

Future<void> main() async {
  final Verificacion verificacion = Verificacion('LSP-01');
  await verificacion.leerRespuesta(Platform.script.resolve('./'));

  verificacion.comprobar('Rectángulo conserva el contrato de Figura', () {
    final parche.Figura figura = parche.Rectangulo(2, 3);
    figura.base = 6;
    figura.altura = 2;
    return figura.area == 12;
  });
  verificacion.comprobar('el subtipo se sustituye sin cambiar el contrato', () {
    final parche.Figura figura = parche.Cuadrado(2);
    figura.base = 6;
    figura.altura = 2;
    return figura.area == 12;
  });

  verificacion.terminar('Caso 02');
}
