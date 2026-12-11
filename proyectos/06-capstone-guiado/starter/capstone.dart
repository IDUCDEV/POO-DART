// Proyecto 06 - Capstone guiado: dominio bancario
//
// Esqueleto de partida. Completa los TODO siguiendo `enunciado.md` y el
// mini-ADR. El resto del dominio sirve como referencia de estilo.
// Debe quedar limpio con `dart analyze`.

abstract interface class Reloj {
  DateTime ahora();
}

class RelojSistema implements Reloj {
  const RelojSistema();

  @override
  DateTime ahora() => DateTime.now();
}

class RelojFijo implements Reloj {
  final DateTime momento;

  const RelojFijo(this.momento);

  @override
  DateTime ahora() => momento;
}

class CuentaId {
  final String valor;

  const CuentaId(this.valor);

  @override
  bool operator ==(Object other) => other is CuentaId && other.valor == valor;

  @override
  int get hashCode => valor.hashCode;

  @override
  String toString() => valor;
}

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

  Dinero operator -(Dinero otro) {
    _validarMoneda(otro);
    final diferencia = centavos - otro.centavos;
    if (diferencia < 0) {
      throw ArgumentError('La resta de Dinero no puede ser negativa');
    }
    return Dinero(diferencia, moneda);
  }

  bool get esCero => centavos == 0;

  bool get esPositivo => centavos > 0;

  void _validarMoneda(Dinero otro) {
    if (otro.moneda != moneda) {
      throw ArgumentError('Monedas distintas: $moneda y ${otro.moneda}');
    }
  }

  @override
  int compareTo(Dinero otro) => centavos.compareTo(otro.centavos);

  @override
  bool operator ==(Object other) =>
      other is Dinero && other.centavos == centavos && other.moneda == moneda;

  @override
  int get hashCode => Object.hash(centavos, moneda);

  @override
  String toString() => '${(centavos / 100).toStringAsFixed(2)} $moneda';
}

sealed class EstadoCuenta {
  const EstadoCuenta();

  String get nombre;
}

class CuentaActiva extends EstadoCuenta {
  const CuentaActiva();

  @override
  String get nombre => 'activa';
}

class CuentaBloqueada extends EstadoCuenta {
  const CuentaBloqueada();

  @override
  String get nombre => 'bloqueada';
}

class CuentaCerrada extends EstadoCuenta {
  const CuentaCerrada();

  @override
  String get nombre => 'cerrada';
}

sealed class BancoException implements Exception {
  final String mensaje;

  const BancoException(this.mensaje);

  @override
  String toString() => '$runtimeType: $mensaje';
}

class CuentaNoEncontradaException extends BancoException {
  const CuentaNoEncontradaException(CuentaId id)
      : super('Cuenta no encontrada: $id');
}

class CuentaDuplicadaException extends BancoException {
  const CuentaDuplicadaException(CuentaId id) : super('Cuenta duplicada: $id');
}

class CuentaNoOperativaException extends BancoException {
  final EstadoCuenta estado;

  CuentaNoOperativaException(CuentaId id, this.estado)
      : super('La cuenta $id no está operativa (${estado.nombre})');
}

class SaldoInsuficienteException extends BancoException {
  final Dinero requerido;
  final Dinero disponible;

  SaldoInsuficienteException(this.requerido, this.disponible)
      : super('Saldo insuficiente: se requieren $requerido y hay $disponible');
}

class MontoInvalidoException extends BancoException {
  const MontoInvalidoException(Dinero monto)
      : super('El monto debe ser positivo: $monto');
}

class OperacionInvalidaException extends BancoException {
  const OperacionInvalidaException(super.mensaje);
}

class Cuenta {
  final CuentaId id;
  final String titular;

  Cuenta({
    required this.id,
    required this.titular,
    Dinero saldoInicial = const Dinero(0, 'EUR'),
  }) : _saldo = saldoInicial {
    if (titular.trim().isEmpty) {
      throw ArgumentError.value(titular, 'titular', 'No puede estar vacío');
    }
    if (saldoInicial.centavos < 0) {
      throw ArgumentError.value(
        saldoInicial.centavos,
        'saldoInicial',
        'No puede ser negativo',
      );
    }
  }

  Dinero _saldo;
  EstadoCuenta _estado = const CuentaActiva();

  Dinero get saldo => _saldo;

  EstadoCuenta get estado => _estado;

  bool get operativa => _estado is CuentaActiva;

  void depositar(Dinero monto) {
    _exigirOperativa();
    _validarMonto(monto);
    _saldo = _saldo + monto;
  }

  void retirar(Dinero monto) {
    // TODO: exige cuenta operativa, valida el monto y no permitas retirar
    // más que `_saldo` (lanza SaldoInsuficienteException).
    throw UnimplementedError();
  }

  void bloquear() {
    if (_estado is CuentaCerrada) {
      throw OperacionInvalidaException('La cuenta $id está cerrada');
    }
    _estado = const CuentaBloqueada();
  }

  void activar() {
    if (_estado is CuentaCerrada) {
      throw OperacionInvalidaException('La cuenta $id está cerrada');
    }
    _estado = const CuentaActiva();
  }

  void cerrar() {
    // TODO: exige cuenta operativa, rechaza un saldo distinto de cero con
    // OperacionInvalidaException y pasa el estado a CuentaCerrada.
    throw UnimplementedError();
  }

  void _exigirOperativa() {
    if (!operativa) {
      throw CuentaNoOperativaException(id, _estado);
    }
  }

  void _validarMonto(Dinero monto) {
    if (!monto.esPositivo) {
      throw MontoInvalidoException(monto);
    }
  }
}

abstract interface class ComisionPolicy {
  Dinero calcular(Dinero monto);
}

class SinComision implements ComisionPolicy {
  const SinComision();

  @override
  Dinero calcular(Dinero monto) => const Dinero(0, 'EUR');
}

class ComisionFija implements ComisionPolicy {
  final Dinero cargo;

  const ComisionFija(this.cargo);

  // TODO: devuelve el cargo fijo.
  @override
  Dinero calcular(Dinero monto) => throw UnimplementedError();
}

class ComisionPorcentaje implements ComisionPolicy {
  final int porcentaje;

  const ComisionPorcentaje(this.porcentaje)
      : assert(porcentaje >= 0 && porcentaje <= 100);

  // TODO: aplica el porcentaje sobre `monto` (redondeo hacia abajo).
  @override
  Dinero calcular(Dinero monto) => throw UnimplementedError();
}

sealed class Movimiento {
  const Movimiento({
    required this.id,
    required this.fecha,
    required this.monto,
  });

  final String id;
  final DateTime fecha;
  final Dinero monto;

  String get tipo;

  Map<String, Object?> toJson();

  static Movimiento fromJson(Map<String, Object?> json) {
    return switch (json['tipo']) {
      'deposito' => Deposito.fromJson(json),
      'retiro' => Retiro.fromJson(json),
      'transferencia' => Transferencia.fromJson(json),
      final Object? otro =>
        throw FormatException('Tipo de movimiento desconocido: $otro'),
    };
  }
}

class Deposito extends Movimiento {
  final CuentaId cuentaId;

  const Deposito({
    required super.id,
    required super.fecha,
    required super.monto,
    required this.cuentaId,
  });

  @override
  String get tipo => 'deposito';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
        'tipo': tipo,
        'id': id,
        'fecha': fecha.toIso8601String(),
        'monto': monto.centavos,
        'moneda': monto.moneda,
        'cuentaId': cuentaId.valor,
      };

  factory Deposito.fromJson(Map<String, Object?> json) => Deposito(
        id: _textoRequerido(json, 'id'),
        fecha: _fechaRequerida(json, 'fecha'),
        monto: _dineroRequerido(json),
        cuentaId: CuentaId(_textoRequerido(json, 'cuentaId')),
      );
}

class Retiro extends Movimiento {
  final CuentaId cuentaId;

  const Retiro({
    required super.id,
    required super.fecha,
    required super.monto,
    required this.cuentaId,
  });

  @override
  String get tipo => 'retiro';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
        'tipo': tipo,
        'id': id,
        'fecha': fecha.toIso8601String(),
        'monto': monto.centavos,
        'moneda': monto.moneda,
        'cuentaId': cuentaId.valor,
      };

  factory Retiro.fromJson(Map<String, Object?> json) => Retiro(
        id: _textoRequerido(json, 'id'),
        fecha: _fechaRequerida(json, 'fecha'),
        monto: _dineroRequerido(json),
        cuentaId: CuentaId(_textoRequerido(json, 'cuentaId')),
      );
}

class Transferencia extends Movimiento {
  final CuentaId origenId;
  final CuentaId destinoId;
  final Dinero comision;

  const Transferencia({
    required super.id,
    required super.fecha,
    required super.monto,
    required this.origenId,
    required this.destinoId,
    required this.comision,
  });

  @override
  String get tipo => 'transferencia';

  Dinero get totalDebitado => monto + comision;

  @override
  Map<String, Object?> toJson() => <String, Object?>{
        'tipo': tipo,
        'id': id,
        'fecha': fecha.toIso8601String(),
        'monto': monto.centavos,
        'moneda': monto.moneda,
        'comision': comision.centavos,
        'origenId': origenId.valor,
        'destinoId': destinoId.valor,
      };

  factory Transferencia.fromJson(Map<String, Object?> json) => Transferencia(
        id: _textoRequerido(json, 'id'),
        fecha: _fechaRequerida(json, 'fecha'),
        monto: _dineroRequerido(json),
        comision: _dineroRequerido(json, claveCentavos: 'comision'),
        origenId: CuentaId(_textoRequerido(json, 'origenId')),
        destinoId: CuentaId(_textoRequerido(json, 'destinoId')),
      );
}

String _textoRequerido(Map<String, Object?> json, String clave) {
  final valor = json[clave];
  if (valor is! String || valor.trim().isEmpty) {
    throw FormatException('Campo $clave inválido');
  }
  return valor;
}

DateTime _fechaRequerida(Map<String, Object?> json, String clave) {
  final valor = _textoRequerido(json, clave);
  return DateTime.parse(valor);
}

Dinero _dineroRequerido(
  Map<String, Object?> json, {
  String claveCentavos = 'monto',
}) {
  final centavos = json[claveCentavos];
  final moneda = json['moneda'];
  if (centavos is! int || centavos < 0) {
    throw FormatException('Campo $claveCentavos inválido');
  }
  if (moneda is! String || moneda.trim().isEmpty) {
    throw const FormatException('Campo moneda inválido');
  }
  return Dinero(centavos, moneda);
}

class ServicioBancario {
  ServicioBancario({
    Reloj reloj = const RelojSistema(),
    ComisionPolicy comision = const SinComision(),
  })  : _reloj = reloj,
        _comision = comision;

  final Reloj _reloj;
  final ComisionPolicy _comision;
  final Map<String, Cuenta> _cuentas = <String, Cuenta>{};
  final List<Movimiento> _movimientos = <Movimiento>[];
  final Map<String, Movimiento> _porClave = <String, Movimiento>{};
  int _secuencia = 0;

  void registrarCuenta(Cuenta cuenta) {
    if (_cuentas.containsKey(cuenta.id.valor)) {
      throw CuentaDuplicadaException(cuenta.id);
    }
    _cuentas[cuenta.id.valor] = cuenta;
  }

  Cuenta cuenta(CuentaId id) {
    final cuenta = _cuentas[id.valor];
    if (cuenta == null) {
      throw CuentaNoEncontradaException(id);
    }
    return cuenta;
  }

  Dinero calcularComision(Dinero monto) => _comision.calcular(monto);

  Movimiento? movimientoIdempotente(String clave) => _porClave[clave];

  List<Movimiento> historialDe(CuentaId id) => _movimientos
      .where(
        (movimiento) => switch (movimiento) {
          Deposito(:final cuentaId) => cuentaId == id,
          Retiro(:final cuentaId) => cuentaId == id,
          Transferencia(:final origenId, :final destinoId) =>
            origenId == id || destinoId == id,
        },
      )
      .toList(growable: false);

  Deposito depositar(CuentaId id, Dinero monto) {
    final destino = cuenta(id);
    destino.depositar(monto);
    final movimiento = Deposito(
      id: _nuevoId(),
      fecha: _reloj.ahora(),
      monto: monto,
      cuentaId: id,
    );
    _movimientos.add(movimiento);
    return movimiento;
  }

  Retiro retirar(CuentaId id, Dinero monto) {
    final origen = cuenta(id);
    origen.retirar(monto);
    final movimiento = Retiro(
      id: _nuevoId(),
      fecha: _reloj.ahora(),
      monto: monto,
      cuentaId: id,
    );
    _movimientos.add(movimiento);
    return movimiento;
  }

  Transferencia transferir(
    CuentaId origenId,
    CuentaId destinoId,
    Dinero monto, {
    String? claveIdempotencia,
  }) {
    // TODO: 1) si `claveIdempotencia` ya existe en `_porClave`, devuelve la
    // transferencia original. 2) rechaza origen == destino y montos no
    // positivos. 3) calcula la comisión con `_comision`, retira
    // `monto + comisión` del origen y deposita `monto` en el destino.
    // 4) crea la Transferencia, guárdala en `_movimientos` y, si hay clave,
    // en `_porClave`.
    throw UnimplementedError();
  }

  String _nuevoId() => 'MOV-${++_secuencia}';
}
