import 'dart:io';

import '../../verificacion_comun.dart';

void main() {
  final Uri base = Platform.script.resolve('./');
  final VerificacionIa verificacion =
      VerificacionIa('Kata 01 — dependencia de infraestructura');
  verificacion.comprobarGeneradoSinCambios(base, 1471230315);
  verificacion.comprobarContrato(base, 'LIMITES');
  verificacion.comprobarRevision(base, 'INV-01');
  verificacion.terminar();
}
