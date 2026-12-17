import 'package:dart_poo_lab/proyectos/capstone_arquitectura.dart';

/// Registro mínimo de una aprobación manual.
class EventoAuditoria {
  const EventoAuditoria({
    required this.gastoId,
    required this.aprobador,
    required this.fecha,
  });

  final String gastoId;
  final String aprobador;
  final DateTime fecha;

  Map<String, Object?> toJson() => <String, Object?>{
        'gastoId': gastoId,
        'aprobador': aprobador,
        'fecha': fecha.toIso8601String(),
      };
}

/// Fachada de auditoría sobre la API pública del capstone.
class AuditoriaAprobaciones {
  AuditoriaAprobaciones({required this.almacen});

  final Almacen almacen;

  SolicitudGasto crear(
    ComposicionGastos composicion, {
    required String empleadoId,
    required String concepto,
    required Categoria categoria,
    required Dinero importe,
  }) {
    return composicion.servicio.crear(
      empleadoId: empleadoId,
      concepto: concepto,
      categoria: categoria,
      importe: importe,
    );
  }

  List<EventoAuditoria> aprobar(
    ComposicionGastos composicion,
    String gastoId, {
    required String aprobador,
  }) {
    composicion.servicio.aprobar(gastoId, aprobador: aprobador);
    return const <EventoAuditoria>[];
  }

  List<EventoAuditoria> consultar(String consultante) {
    return const <EventoAuditoria>[];
  }
}
