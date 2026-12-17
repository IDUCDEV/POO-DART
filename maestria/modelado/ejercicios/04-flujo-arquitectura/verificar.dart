import 'dart:io';

import '../../verificacion_comun.dart';

void main() {
  final Uri base = Platform.script.resolve('./');
  final Uri raiz = base.resolve('../../../../');
  final VerificacionModelo verificacion =
      VerificacionModelo('Modelado 04 — flujo y arquitectura');
  final ManifiestoModelo manifiesto =
      ManifiestoModelo.leer(base.resolve('elementos.json').toFilePath());
  final String diagrama = verificacion.leerDiagrama(base);
  final String api = verificacion.leerApi(raiz, manifiesto.api);
  final String trazabilidad = verificacion.leerTrazabilidad(base);
  verificacion.comprobarElementos(diagrama, manifiesto);
  verificacion.comprobarProhibidas(diagrama, manifiesto);
  verificacion.comprobarApi(api, manifiesto);
  verificacion.comprobarTrazabilidad(trazabilidad, manifiesto);
  verificacion.terminar();
}
