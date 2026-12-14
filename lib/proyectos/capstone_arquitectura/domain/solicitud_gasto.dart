// Capa de dominio: reglas de negocio puras, sin persistencia ni reloj global.

import 'dinero.dart';

class GastoException implements Exception {
  final String mensaje;

  const GastoException(this.mensaje);

  @override
  String toString() => 'GastoException: $mensaje';
}

enum Categoria {
  viaje('Viaje'),
  comida('Comida'),
  material('Material'),
  formacion('Formación');

  final String etiqueta;

  const Categoria(this.etiqueta);
}

/// Estado de una solicitud de gasto. Es `sealed` para obligar a un `switch`
/// exhaustivo en la capa de aplicación.
sealed class EstadoSolicitud {
  const EstadoSolicitud();

  String get nombre;
}

final class Pendiente extends EstadoSolicitud {
  const Pendiente();

  @override
  String get nombre => 'pendiente';
}

final class Aprobada extends EstadoSolicitud {
  final DateTime fecha;
  final String aprobadaPor;

  const Aprobada({required this.fecha, required this.aprobadaPor});

  @override
  String get nombre => 'aprobada';
}

final class Rechazada extends EstadoSolicitud {
  final DateTime fecha;
  final String motivo;

  const Rechazada({required this.fecha, required this.motivo});

  @override
  String get nombre => 'rechazada';
}

class SolicitudGasto {
  final String id;
  final String empleadoId;
  final String concepto;
  final Categoria categoria;
  final Dinero importe;
  final DateTime creadaEn;
  final EstadoSolicitud estado;

  SolicitudGasto({
    required this.id,
    required this.empleadoId,
    required this.concepto,
    required this.categoria,
    required this.importe,
    required this.creadaEn,
    required this.estado,
  }) {
    if (id.trim().isEmpty) {
      throw const GastoException('El id es obligatorio');
    }
    if (empleadoId.trim().isEmpty) {
      throw const GastoException('El empleado es obligatorio');
    }
    if (concepto.trim().isEmpty) {
      throw const GastoException('El concepto es obligatorio');
    }
    if (!importe.esPositivo) {
      throw const GastoException('El importe debe ser positivo');
    }
  }

  bool get estaPendiente => estado is Pendiente;
  bool get estaAprobada => estado is Aprobada;
  bool get estaRechazada => estado is Rechazada;

  SolicitudGasto conEstado(EstadoSolicitud nuevo) => SolicitudGasto(
        id: id,
        empleadoId: empleadoId,
        concepto: concepto,
        categoria: categoria,
        importe: importe,
        creadaEn: creadaEn,
        estado: nuevo,
      );

  @override
  String toString() =>
      '$id ($empleadoId): $concepto, $importe, ${estado.nombre}';
}
