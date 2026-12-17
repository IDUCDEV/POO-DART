// Solución de referencia del ejercicio 03. No se importa desde el verificador.
import 'dart:convert';

import 'package:dart_poo_lab/proyectos/capstone_arquitectura.dart';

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

  factory EventoAuditoria.fromJson(Map<String, Object?> json) {
    return EventoAuditoria(
      gastoId: json['gastoId']! as String,
      aprobador: json['aprobador']! as String,
      fecha: DateTime.parse(json['fecha']! as String),
    );
  }
}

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
    final SolicitudGasto aprobada =
        composicion.servicio.aprobar(gastoId, aprobador: aprobador);
    final Aprobada estado = aprobada.estado as Aprobada;
    final EventoAuditoria evento = EventoAuditoria(
      gastoId: aprobada.id,
      aprobador: estado.aprobadaPor,
      fecha: estado.fecha,
    );
    final List<Map<String, Object?>> datos = <Map<String, Object?>>[
      for (final EventoAuditoria anterior in consultar('auditor'))
        anterior.toJson(),
      evento.toJson(),
    ];
    almacen.escribir(jsonEncode(datos));
    return <EventoAuditoria>[evento];
  }

  List<EventoAuditoria> consultar(String consultante) {
    if (consultante != 'auditor') {
      return const <EventoAuditoria>[];
    }
    final String? contenido = almacen.leer();
    if (contenido == null) {
      return const <EventoAuditoria>[];
    }
    final Object? decodificado = jsonDecode(contenido);
    if (decodificado is! List<dynamic>) {
      return const <EventoAuditoria>[];
    }
    return decodificado
        .whereType<Map<String, dynamic>>()
        .map(EventoAuditoria.fromJson)
        .toList(growable: false);
  }
}
