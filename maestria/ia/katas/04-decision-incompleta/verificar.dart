import 'dart:io';

import '../../verificacion_comun.dart';

void main() {
  final Uri base = Platform.script.resolve('./');
  final VerificacionIa verificacion =
      VerificacionIa('Kata 04 — decisión incompleta');
  verificacion.comprobarGeneradoSinCambios(base, 1217122739);
  verificacion.comprobarContrato(base, 'CRITERIOS');
  verificacion.comprobarRevision(base, 'INV-04');
  verificacion.terminar();
}
