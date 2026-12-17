import 'dart:io';

import '../../verificacion_comun.dart';

void main() {
  final Uri base = Platform.script.resolve('./');
  final VerificacionIa verificacion =
      VerificacionIa('Kata 03 — constructor público');
  verificacion.comprobarGeneradoSinCambios(base, 1388390084);
  verificacion.comprobarContrato(base, 'INVARIANTES');
  verificacion.comprobarRevision(base, 'INV-03');
  verificacion.terminar();
}
