// Capa de dominio: política de aprobación independiente de la persistencia.

import 'dinero.dart';
import 'solicitud_gasto.dart';

abstract interface class PoliticaAprobacion {
  EstadoSolicitud evaluar({required Dinero importe, required DateTime ahora});
}

/// Aprueba automáticamente los importes que no superan el umbral.
class UmbralAprobacion implements PoliticaAprobacion {
  final Dinero limite;
  final String origenAprobacion;

  const UmbralAprobacion(
    this.limite, {
    this.origenAprobacion = 'automática',
  });

  @override
  EstadoSolicitud evaluar({required Dinero importe, required DateTime ahora}) {
    if (importe.compareTo(limite) <= 0) {
      return Aprobada(fecha: ahora, aprobadaPor: origenAprobacion);
    }
    return const Pendiente();
  }
}
