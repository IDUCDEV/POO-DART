class Dinero implements Comparable<Dinero> {
  final int centavos;
  final String moneda;

  const Dinero(this.centavos, this.moneda);

  factory Dinero.desde(double cantidad, String moneda) =>
      Dinero((cantidad * 100).round(), moneda);

  Dinero operator +(Dinero otro) {
    _validarMoneda(otro);
    return Dinero(centavos + otro.centavos, moneda);
  }

  Dinero operator *(int factor) => Dinero(centavos * factor, moneda);

  @override
  int compareTo(Dinero otro) => centavos.compareTo(otro.centavos);

  @override
  bool operator ==(Object other) =>
      other is Dinero && other.centavos == centavos && other.moneda == moneda;

  @override
  int get hashCode => Object.hash(centavos, moneda);

  void _validarMoneda(Dinero otro) {
    if (otro.moneda != moneda) {
      throw ArgumentError('Monedas distintas: $moneda y ${otro.moneda}');
    }
  }

  @override
  String toString() => '${(centavos / 100).toStringAsFixed(2)} $moneda';
}

class RangoFechas {
  final DateTime inicio;
  final DateTime fin;

  RangoFechas(this.inicio, this.fin) {
    if (!fin.isAfter(inicio)) {
      throw ArgumentError('El fin debe ser posterior al inicio');
    }
  }

  int get noches => fin.difference(inicio).inDays;

  bool solapaCon(RangoFechas otro) =>
      inicio.isBefore(otro.fin) && otro.inicio.isBefore(fin);

  bool contiene(DateTime dia) => !dia.isBefore(inicio) && dia.isBefore(fin);

  @override
  bool operator ==(Object other) =>
      other is RangoFechas && other.inicio == inicio && other.fin == fin;

  @override
  int get hashCode => Object.hash(inicio, fin);

  @override
  String toString() =>
      '[${inicio.toIso8601String()}, ${fin.toIso8601String()})';
}

class Recurso {
  final String id;
  final String nombre;
  final Dinero precioNoche;

  const Recurso({
    required this.id,
    required this.nombre,
    required this.precioNoche,
  });
}

abstract interface class PoliticaPrecio {
  Dinero calcular(Recurso recurso, RangoFechas rango);
}

class PrecioBase implements PoliticaPrecio {
  const PrecioBase();

  @override
  Dinero calcular(Recurso recurso, RangoFechas rango) =>
      recurso.precioNoche * rango.noches;
}

class PrecioTemporadaAlta implements PoliticaPrecio {
  final RangoFechas temporada;
  final int recargoPorcentaje;

  const PrecioTemporadaAlta({
    required this.temporada,
    required this.recargoPorcentaje,
  });

  @override
  Dinero calcular(Recurso recurso, RangoFechas rango) {
    var total = 0;
    var dia = rango.inicio;
    while (dia.isBefore(rango.fin)) {
      var noche = recurso.precioNoche.centavos;
      if (temporada.contiene(dia)) {
        noche += noche * recargoPorcentaje ~/ 100;
      }
      total += noche;
      dia = dia.add(const Duration(days: 1));
    }
    return Dinero(total, recurso.precioNoche.moneda);
  }
}

abstract interface class PoliticaReembolso {
  Dinero calcular(Reserva reserva, DateTime ahora);
}

class ReembolsoEscalonado implements PoliticaReembolso {
  const ReembolsoEscalonado();

  @override
  Dinero calcular(Reserva reserva, DateTime ahora) {
    final dias = reserva.rango.inicio.difference(ahora).inDays;
    if (dias >= 2) {
      return reserva.total;
    }
    return Dinero(reserva.total.centavos ~/ 2, reserva.total.moneda);
  }
}

class ReservaException implements Exception {
  final String mensaje;

  const ReservaException(this.mensaje);

  @override
  String toString() => '$runtimeType: $mensaje';
}

class RecursoNoEncontradoException extends ReservaException {
  const RecursoNoEncontradoException(String id)
      : super('Recurso no encontrado: $id');
}

class NoDisponibleException extends ReservaException {
  const NoDisponibleException(String id) : super('Recurso no disponible: $id');
}

class ReservaNoEncontradaException extends ReservaException {
  const ReservaNoEncontradaException(String id)
      : super('Reserva no encontrada: $id');
}

class Reserva {
  final String id;
  final String recursoId;
  final RangoFechas rango;
  final Dinero total;
  bool _cancelada = false;

  Reserva({
    required this.id,
    required this.recursoId,
    required this.rango,
    required this.total,
  });

  bool get cancelada => _cancelada;

  void marcarCancelada() => _cancelada = true;

  Map<String, Object?> toJson() => <String, Object?>{
        'id': id,
        'recursoId': recursoId,
        'inicio': rango.inicio.toIso8601String(),
        'fin': rango.fin.toIso8601String(),
        'total': total.centavos,
        'moneda': total.moneda,
        'cancelada': _cancelada,
      };

  factory Reserva.fromJson(Map<String, Object?> json) {
    final id = json['id'];
    final recursoId = json['recursoId'];
    final inicio = json['inicio'];
    final fin = json['fin'];
    final total = json['total'];
    final moneda = json['moneda'];
    final cancelada = json['cancelada'];
    if (id is! String || id.isEmpty) {
      throw const FormatException('id inválido');
    }
    if (recursoId is! String || recursoId.isEmpty) {
      throw const FormatException('recursoId inválido');
    }
    if (inicio is! String || fin is! String) {
      throw const FormatException('fechas inválidas');
    }
    if (total is! int || total < 0 || moneda is! String) {
      throw const FormatException('total inválido');
    }
    if (cancelada is! bool) {
      throw const FormatException('cancelada inválida');
    }
    late final RangoFechas rango;
    try {
      rango = RangoFechas(DateTime.parse(inicio), DateTime.parse(fin));
    } on ArgumentError catch (error) {
      throw FormatException('rango inválido: ${error.message}');
    } on FormatException catch (error) {
      throw FormatException('fecha inválida: ${error.message}');
    }
    final reserva = Reserva(
      id: id,
      recursoId: recursoId,
      rango: rango,
      total: Dinero(total, moneda),
    );
    if (cancelada) {
      reserva.marcarCancelada();
    }
    return reserva;
  }
}

class MotorReservas {
  final Map<String, Recurso> _recursos = <String, Recurso>{};
  final Map<String, Reserva> _reservas = <String, Reserva>{};
  final Map<String, String> _porClave = <String, String>{};
  final PoliticaPrecio _precio;
  final PoliticaReembolso _reembolso;
  int _secuencia = 0;

  MotorReservas({
    PoliticaPrecio precio = const PrecioBase(),
    PoliticaReembolso reembolso = const ReembolsoEscalonado(),
  })  : _precio = precio,
        _reembolso = reembolso;

  void registrarRecurso(Recurso recurso) => _recursos[recurso.id] = recurso;

  Recurso recurso(String id) {
    final recurso = _recursos[id];
    if (recurso == null) {
      throw RecursoNoEncontradoException(id);
    }
    return recurso;
  }

  Reserva? reserva(String id) => _reservas[id];

  List<Reserva> reservasDe(String recursoId) => _reservas.values
      .where((reserva) => reserva.recursoId == recursoId)
      .toList(growable: false);

  bool estaDisponible(String recursoId, RangoFechas rango) {
    recurso(recursoId);
    for (final reserva in _reservas.values) {
      if (reserva.recursoId == recursoId &&
          !reserva.cancelada &&
          reserva.rango.solapaCon(rango)) {
        return false;
      }
    }
    return true;
  }

  Reserva reservar(
    String recursoId,
    RangoFechas rango, {
    String? claveIdempotencia,
  }) {
    if (claveIdempotencia != null) {
      final existente = _porClave[claveIdempotencia];
      if (existente != null) {
        return _reservas[existente]!;
      }
    }
    final recursoActual = recurso(recursoId);
    if (!estaDisponible(recursoId, rango)) {
      throw NoDisponibleException(recursoId);
    }
    final reserva = Reserva(
      id: 'R${++_secuencia}',
      recursoId: recursoId,
      rango: rango,
      total: _precio.calcular(recursoActual, rango),
    );
    _reservas[reserva.id] = reserva;
    if (claveIdempotencia != null) {
      _porClave[claveIdempotencia] = reserva.id;
    }
    return reserva;
  }

  Dinero cancelar(String reservaId, {DateTime? ahora}) {
    final reserva = _reservas[reservaId];
    if (reserva == null) {
      throw ReservaNoEncontradaException(reservaId);
    }
    if (reserva.cancelada) {
      throw ReservaException('La reserva ya fue cancelada: $reservaId');
    }
    final reembolso = _reembolso.calcular(reserva, ahora ?? DateTime.now());
    reserva.marcarCancelada();
    return reembolso;
  }
}
