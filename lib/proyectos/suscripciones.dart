// Proyecto 07 - Servicio de suscripciones
//
// Ejemplo de arquitectura de puertos y adaptadores: el caso de uso
// `ServicioSuscripciones` solo conoce interfaces, y un composition root
// decide qué implementaciones concretas se cablean.

/// Importe monetario en centavos y con moneda explícita.
class Dinero {
  final int centavos;
  final String moneda;

  const Dinero(this.centavos, this.moneda);

  factory Dinero.desde(double cantidad, {String moneda = 'EUR'}) =>
      Dinero((cantidad * 100).round(), moneda);

  Dinero operator +(Dinero otro) {
    _validarMoneda(otro);
    return Dinero(centavos + otro.centavos, moneda);
  }

  Dinero operator *(int factor) => Dinero(centavos * factor, moneda);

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

// ---------------------------------------------------------------------------
// Puertos
// ---------------------------------------------------------------------------

/// Puerto de tiempo: permite fechas deterministas en tests.
abstract interface class Reloj {
  DateTime ahora();
}

/// Puerto de cobro: el servicio no sabe si es una pasarela real o un fake.
abstract interface class PasarelaPago {
  Cobro cobrar({
    required String clienteId,
    required Dinero importe,
    required String concepto,
  });
}

/// Puerto de persistencia de suscripciones.
abstract interface class RepositorioSuscripciones {
  void guardar(Suscripcion suscripcion);

  Suscripcion? buscar(String id);

  List<Suscripcion> listar();

  List<Suscripcion> porCliente(String clienteId);
}

/// Puerto de notificaciones al cliente.
abstract interface class Notificador {
  void enviar({required String destino, required String mensaje});
}

// ---------------------------------------------------------------------------
// Adaptadores en memoria y de sistema
// ---------------------------------------------------------------------------

class RelojSistema implements Reloj {
  const RelojSistema();

  @override
  DateTime ahora() => DateTime.now();
}

class RelojFijo implements Reloj {
  DateTime _momento;

  RelojFijo(this._momento);

  @override
  DateTime ahora() => _momento;

  void avanzar(Duration duracion) => _momento = _momento.add(duracion);
}

class Cobro {
  final bool aprobado;
  final String referencia;
  final String? motivo;
  final Dinero? importe;

  const Cobro.aprobado(this.referencia, {this.importe})
      : aprobado = true,
        motivo = null;

  const Cobro.rechazado(this.motivo, {this.importe})
      : aprobado = false,
        referencia = '';

  @override
  String toString() =>
      aprobado ? 'Cobro aprobado ($referencia)' : 'Cobro rechazado ($motivo)';
}

class PasarelaEnMemoria implements PasarelaPago {
  /// Permite simular un rechazo sin cambiar el servicio.
  bool aprobada;
  String motivoRechazo;
  final List<Cobro> cobros = <Cobro>[];

  PasarelaEnMemoria({
    this.aprobada = true,
    this.motivoRechazo = 'Tarjeta rechazada',
  });

  @override
  Cobro cobrar({
    required String clienteId,
    required Dinero importe,
    required String concepto,
  }) {
    final cobro = aprobada
        ? Cobro.aprobado('ref-${cobros.length + 1}-$clienteId',
            importe: importe)
        : Cobro.rechazado(motivoRechazo, importe: importe);
    cobros.add(cobro);
    return cobro;
  }
}

class RepositorioSuscripcionesEnMemoria implements RepositorioSuscripciones {
  final Map<String, Suscripcion> _suscripciones = <String, Suscripcion>{};

  @override
  void guardar(Suscripcion suscripcion) =>
      _suscripciones[suscripcion.id] = suscripcion;

  @override
  Suscripcion? buscar(String id) => _suscripciones[id];

  @override
  List<Suscripcion> listar() => _suscripciones.values.toList(growable: false);

  @override
  List<Suscripcion> porCliente(String clienteId) => _suscripciones.values
      .where((suscripcion) => suscripcion.clienteId == clienteId)
      .toList(growable: false);
}

class Mensaje {
  final String destino;
  final String mensaje;

  const Mensaje({required this.destino, required this.mensaje});

  @override
  String toString() => '[$destino] $mensaje';
}

class NotificadorEnMemoria implements Notificador {
  final List<Mensaje> mensajes = <Mensaje>[];

  @override
  void enviar({required String destino, required String mensaje}) =>
      mensajes.add(Mensaje(destino: destino, mensaje: mensaje));
}

class NotificadorConsola implements Notificador {
  const NotificadorConsola();

  @override
  void enviar({required String destino, required String mensaje}) =>
      print('[notifica $destino] $mensaje');
}

// ---------------------------------------------------------------------------
// Dominio
// ---------------------------------------------------------------------------

class Plan {
  final String id;
  final String nombre;
  final Dinero precioMensual;
  final int duracionDias;

  Plan({
    required this.id,
    required this.nombre,
    required this.precioMensual,
    this.duracionDias = 30,
  }) {
    if (duracionDias <= 0) {
      throw ArgumentError('La duración debe ser positiva');
    }
    if (precioMensual.centavos <= 0) {
      throw ArgumentError('El precio debe ser positivo');
    }
  }
}

enum EstadoSuscripcion { activa, vencida, cancelada }

class Suscripcion {
  final String id;
  final String clienteId;
  final Plan plan;
  final DateTime _inicio;
  DateTime _fin;
  EstadoSuscripcion _estado;

  Suscripcion({
    required this.id,
    required this.clienteId,
    required this.plan,
    required DateTime inicio,
    required DateTime fin,
    EstadoSuscripcion estado = EstadoSuscripcion.activa,
  })  : _inicio = inicio,
        _fin = fin,
        _estado = estado {
    if (!fin.isAfter(inicio)) {
      throw ArgumentError('El fin debe ser posterior al inicio');
    }
  }

  DateTime get inicio => _inicio;
  DateTime get fin => _fin;
  EstadoSuscripcion get estado => _estado;
  bool get cancelada => _estado == EstadoSuscripcion.cancelada;

  bool estaVigenteEn(DateTime momento) =>
      _estado == EstadoSuscripcion.activa &&
      !momento.isBefore(_inicio) &&
      momento.isBefore(_fin);

  void renovar(DateTime ahora, {int? duracionDias}) {
    if (cancelada) {
      throw TransicionInvalidaException(
        'No se puede renovar una suscripción cancelada: $id',
      );
    }
    final desde = _fin.isAfter(ahora) ? _fin : ahora;
    _fin = desde.add(Duration(days: duracionDias ?? plan.duracionDias));
    _estado = EstadoSuscripcion.activa;
  }

  void cancelar() {
    if (cancelada) {
      throw TransicionInvalidaException(
        'La suscripción ya estaba cancelada: $id',
      );
    }
    _estado = EstadoSuscripcion.cancelada;
  }

  void marcarVencida() => _estado = EstadoSuscripcion.vencida;
}

class SuscripcionException implements Exception {
  final String mensaje;

  const SuscripcionException(this.mensaje);

  @override
  String toString() => '$runtimeType: $mensaje';
}

class PagoRechazadoException extends SuscripcionException {
  const PagoRechazadoException(String motivo)
      : super('Pago rechazado: $motivo');
}

class SuscripcionNoEncontradaException extends SuscripcionException {
  const SuscripcionNoEncontradaException(String id)
      : super('Suscripción no encontrada: $id');
}

class TransicionInvalidaException extends SuscripcionException {
  const TransicionInvalidaException(String mensaje) : super(mensaje);
}

// ---------------------------------------------------------------------------
// Caso de uso
// ---------------------------------------------------------------------------

class ServicioSuscripciones {
  final Reloj reloj;
  final PasarelaPago pasarela;
  final RepositorioSuscripciones repositorio;
  final Notificador notificador;
  int _secuencia = 0;

  ServicioSuscripciones({
    required this.reloj,
    required this.pasarela,
    required this.repositorio,
    required this.notificador,
  });

  Suscripcion alta({required String clienteId, required Plan plan}) {
    if (clienteId.trim().isEmpty) {
      throw ArgumentError('El cliente es obligatorio');
    }
    _cobrar(clienteId, plan, 'Alta ${plan.id}');
    final ahora = reloj.ahora();
    final suscripcion = Suscripcion(
      id: 'S${++_secuencia}',
      clienteId: clienteId,
      plan: plan,
      inicio: ahora,
      fin: ahora.add(Duration(days: plan.duracionDias)),
    );
    repositorio.guardar(suscripcion);
    notificador.enviar(
      destino: clienteId,
      mensaje: 'Suscripción ${suscripcion.id} activada en ${plan.nombre}',
    );
    return suscripcion;
  }

  Suscripcion renovar(String id) {
    final suscripcion = _obtener(id);
    _cobrar(suscripcion.clienteId, suscripcion.plan, 'Renovación $id');
    suscripcion.renovar(reloj.ahora());
    repositorio.guardar(suscripcion);
    notificador.enviar(
      destino: suscripcion.clienteId,
      mensaje: 'Suscripción ${suscripcion.id} renovada hasta '
          '${suscripcion.fin.toIso8601String()}',
    );
    return suscripcion;
  }

  void cancelar(String id) {
    final suscripcion = _obtener(id);
    suscripcion.cancelar();
    repositorio.guardar(suscripcion);
    notificador.enviar(
      destino: suscripcion.clienteId,
      mensaje: 'Suscripción ${suscripcion.id} cancelada',
    );
  }

  List<Suscripcion> vencidas() {
    final ahora = reloj.ahora();
    final resultado = <Suscripcion>[];
    for (final suscripcion in repositorio.listar()) {
      if (suscripcion.estado == EstadoSuscripcion.activa &&
          !suscripcion.estaVigenteEn(ahora)) {
        suscripcion.marcarVencida();
        repositorio.guardar(suscripcion);
        resultado.add(suscripcion);
      }
    }
    return List<Suscripcion>.unmodifiable(resultado);
  }

  Suscripcion _obtener(String id) =>
      repositorio.buscar(id) ?? (throw SuscripcionNoEncontradaException(id));

  void _cobrar(String clienteId, Plan plan, String concepto) {
    final cobro = pasarela.cobrar(
      clienteId: clienteId,
      importe: plan.precioMensual,
      concepto: concepto,
    );
    if (!cobro.aprobado) {
      throw PagoRechazadoException(cobro.motivo ?? 'sin motivo');
    }
  }
}

// ---------------------------------------------------------------------------
// Composition root
// ---------------------------------------------------------------------------

class ContenedorSuscripciones {
  final Reloj reloj;
  final PasarelaPago pasarela;
  final RepositorioSuscripciones repositorio;
  final Notificador notificador;
  final ServicioSuscripciones servicio;

  ContenedorSuscripciones({
    required this.reloj,
    required this.pasarela,
    required this.repositorio,
    required this.notificador,
  }) : servicio = ServicioSuscripciones(
          reloj: reloj,
          pasarela: pasarela,
          repositorio: repositorio,
          notificador: notificador,
        );

  /// Cableado de producción: reloj real, consola y adaptadores en memoria.
  factory ContenedorSuscripciones.produccion() => ContenedorSuscripciones(
        reloj: const RelojSistema(),
        pasarela: PasarelaEnMemoria(),
        repositorio: RepositorioSuscripcionesEnMemoria(),
        notificador: const NotificadorConsola(),
      );

  /// Cableado determinista para pruebas y demos.
  factory ContenedorSuscripciones.pruebas({
    RelojFijo? reloj,
    bool pagoAprobado = true,
  }) {
    final relojFinal = reloj ?? RelojFijo(DateTime.utc(2026, 1, 1));
    return ContenedorSuscripciones(
      reloj: relojFinal,
      pasarela: PasarelaEnMemoria(aprobada: pagoAprobado),
      repositorio: RepositorioSuscripcionesEnMemoria(),
      notificador: NotificadorEnMemoria(),
    );
  }
}
