// Proyecto 10 - Capstone de arquitectura
//
// Capa de dominio ya resuelta. No la modifiques: el reto está en las capas
// de aplicación e infraestructura.
//
// Este archivo debe quedar limpio con `dart analyze`.

// Capa de dominio: no conoce infraestructura, JSON ni entrada/salida.

class Dinero implements Comparable<Dinero> {
  final int centavos;
  final String moneda;

  const Dinero(this.centavos, this.moneda);

  factory Dinero.desde(double cantidad, {String moneda = 'EUR'}) =>
      Dinero((cantidad * 100).round(), moneda);

  bool get esPositivo => centavos > 0;

  Dinero operator +(Dinero otro) {
    _validarMoneda(otro);
    return Dinero(centavos + otro.centavos, moneda);
  }

  Dinero operator -(Dinero otro) {
    _validarMoneda(otro);
    return Dinero(centavos - otro.centavos, moneda);
  }

  Dinero operator *(int factor) => Dinero(centavos * factor, moneda);

  @override
  int compareTo(Dinero otro) {
    _validarMoneda(otro);
    return centavos.compareTo(otro.centavos);
  }

  @override
  bool operator ==(Object other) =>
      other is Dinero && other.centavos == centavos && other.moneda == moneda;

  @override
  int get hashCode => Object.hash(centavos, moneda);

  @override
  String toString() => '${(centavos / 100).toStringAsFixed(2)} $moneda';

  void _validarMoneda(Dinero otro) {
    if (otro.moneda != moneda) {
      throw ArgumentError('Monedas distintas: $moneda y ${otro.moneda}');
    }
  }
}

// Capa de dominio: reglas de negocio puras, sin persistencia ni reloj global.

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

// Capa de dominio: política de aprobación independiente de la persistencia.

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
