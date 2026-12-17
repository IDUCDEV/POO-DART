import 'dart:io';

import '../../verificacion_comun.dart';

void main() {
  final Uri base = Platform.script.resolve('./');
  final VerificacionIa verificacion =
      VerificacionIa('Kata 02 — reloj oculto');
  verificacion.comprobarGeneradoSinCambios(base, 2135184829);
  verificacion.comprobarContrato(base, 'INVARIANTES');
  verificacion.comprobarRevision(base, 'INV-02');
  verificacion.terminar();
}
