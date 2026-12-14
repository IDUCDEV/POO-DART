// Proyecto 08 - Motor de tarifas de envío
//
// Esqueleto de partida. Completa los TODO siguiendo `enunciado.md` y
// `rubrica.md`. El objetivo es que ningún dato inválido lance excepciones:
// todo fallo se devuelve como `Err`.
//
// Este archivo debe quedar limpio con `dart analyze`.

/// Resultado explícito de una operación que puede fallar.
sealed class Result<T> {
  const Result();

  bool get esOk => this is Ok<T>;

  Fallo? get fallo => switch (this) {
        Ok<T>() => null,
        Err<T>(:final fallo) => fallo,
      };

  T getOrElse(T alterno) {
    // TODO: devuelve el valor si es Ok y el alterno si es Err.
    throw UnimplementedError('Implementa getOrElse');
  }

  Result<R> map<R>(R Function(T valor) transformar) {
    // TODO: transforma el valor de Ok y propaga el Fallo de Err.
    throw UnimplementedError('Implementa map');
  }

  Result<R> flatMap<R>(Result<R> Function(T valor) transformar) {
    // TODO: encadena otra operación con Result y corta en el primer Err.
    throw UnimplementedError('Implementa flatMap');
  }

  R fold<R>({
    required R Function(T valor) ok,
    required R Function(Fallo fallo) err,
  }) {
    // TODO: consume el camino Ok con `ok` y el camino Err con `err`.
    throw UnimplementedError('Implementa fold');
  }
}

final class Ok<T> extends Result<T> {
  final T valor;

  const Ok(this.valor);

  @override
  bool operator ==(Object other) => other is Ok<T> && other.valor == valor;

  @override
  int get hashCode => valor.hashCode;

  @override
  String toString() => 'Ok($valor)';
}

final class Err<T> extends Result<T> {
  @override
  final Fallo fallo;

  const Err(this.fallo);

  @override
  bool operator ==(Object other) =>
      other is Err<T> &&
      other.fallo.codigo == fallo.codigo &&
      other.fallo.mensaje == fallo.mensaje &&
      other.fallo.campo == fallo.campo;

  @override
  int get hashCode => Object.hash(fallo.codigo, fallo.mensaje, fallo.campo);

  @override
  String toString() => 'Err($fallo)';
}

class Fallo {
  final String codigo;
  final String mensaje;
  final String? campo;

  const Fallo(this.codigo, this.mensaje, {this.campo});

  @override
  String toString() =>
      campo == null ? '$codigo: $mensaje' : '$codigo ($campo): $mensaje';
}

// ---------------------------------------------------------------------------
// Value objects con smart constructors
// ---------------------------------------------------------------------------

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

class Peso {
  static const int maximoGramos = 50000;

  final int gramos;

  const Peso._(this.gramos);

  static Result<Peso> crear(int gramos) {
    // TODO: devuelve Err('peso_invalido') si gramos <= 0 y
    // Err('peso_excesivo') si supera maximoGramos. En otro caso, Ok.
    throw UnimplementedError('Implementa el smart constructor de Peso');
  }

  int get kilosFacturables => (gramos / 1000).ceil();

  @override
  bool operator ==(Object other) => other is Peso && other.gramos == gramos;

  @override
  int get hashCode => gramos.hashCode;

  @override
  String toString() => '$gramos g';
}

enum Zona {
  centro('Centro'),
  norte('Norte'),
  sur('Sur'),
  internacional('Internacional');

  final String etiqueta;

  const Zona(this.etiqueta);
}

class Direccion {
  final String calle;
  final String codigoPostal;
  final Zona zona;

  const Direccion._({
    required this.calle,
    required this.codigoPostal,
    required this.zona,
  });

  static Result<Direccion> crear({
    required String calle,
    required String codigoPostal,
    required Zona zona,
  }) {
    // TODO: recorta la calle y valida que no esté vacía
    // (calle_vacia) y que el código postal tenga 5 dígitos (cp_invalido).
    throw UnimplementedError('Implementa el smart constructor de Direccion');
  }

  @override
  bool operator ==(Object other) =>
      other is Direccion &&
      other.calle == calle &&
      other.codigoPostal == codigoPostal &&
      other.zona == zona;

  @override
  int get hashCode => Object.hash(calle, codigoPostal, zona);

  @override
  String toString() => '$calle, $codigoPostal (${zona.etiqueta})';
}

class Envio {
  final Direccion destino;
  final Peso peso;
  final bool express;
  final bool asegurado;

  const Envio({
    required this.destino,
    required this.peso,
    this.express = false,
    this.asegurado = false,
  });

  Zona get zona => destino.zona;
}

// ---------------------------------------------------------------------------
// Especificaciones combinables
// ---------------------------------------------------------------------------

abstract class Especificacion<T> {
  const Especificacion();

  bool es(T valor);

  Especificacion<T> y(Especificacion<T> otra) => _Y<T>(this, otra);

  Especificacion<T> o(Especificacion<T> otra) => _O<T>(this, otra);

  Especificacion<T> no() => _No<T>(this);
}

class _Y<T> extends Especificacion<T> {
  final Especificacion<T> izquierda;
  final Especificacion<T> derecha;

  const _Y(this.izquierda, this.derecha);

  @override
  bool es(T valor) {
    // TODO: ambas especificaciones deben cumplirse.
    throw UnimplementedError('Implementa la conjunción de especificaciones');
  }
}

class _O<T> extends Especificacion<T> {
  final Especificacion<T> izquierda;
  final Especificacion<T> derecha;

  const _O(this.izquierda, this.derecha);

  @override
  bool es(T valor) {
    // TODO: al menos una especificación debe cumplirse.
    throw UnimplementedError('Implementa la disyunción de especificaciones');
  }
}

class _No<T> extends Especificacion<T> {
  final Especificacion<T> especificacion;

  const _No(this.especificacion);

  @override
  bool es(T valor) {
    // TODO: niega la especificación envuelta.
    throw UnimplementedError('Implementa la negación de especificaciones');
  }
}

class Predicado<T> extends Especificacion<T> {
  final bool Function(T valor) prueba;

  const Predicado(this.prueba);

  @override
  bool es(T valor) {
    // TODO: delega en la función `prueba`.
    throw UnimplementedError('Implementa el predicado');
  }
}

class PesoMaximo extends Especificacion<Envio> {
  final int gramos;

  const PesoMaximo(this.gramos);

  @override
  bool es(Envio valor) {
    // TODO: compara el peso del envío con el máximo.
    throw UnimplementedError('Implementa PesoMaximo');
  }
}

class ZonaPermitida extends Especificacion<Envio> {
  final Set<Zona> zonas;

  const ZonaPermitida(this.zonas);

  @override
  bool es(Envio valor) {
    // TODO: comprueba que la zona del envío está permitida.
    throw UnimplementedError('Implementa ZonaPermitida');
  }
}

class EsExpress extends Especificacion<Envio> {
  const EsExpress();

  @override
  bool es(Envio valor) {
    // TODO: comprueba la marca express del envío.
    throw UnimplementedError('Implementa EsExpress');
  }
}

class EsAsegurado extends Especificacion<Envio> {
  const EsAsegurado();

  @override
  bool es(Envio valor) {
    // TODO: comprueba la marca asegurado del envío.
    throw UnimplementedError('Implementa EsAsegurado');
  }
}

// ---------------------------------------------------------------------------
// Tarifas y decoradores
// ---------------------------------------------------------------------------

class TarifaBase {
  final Map<Zona, Dinero> porZona;
  final Dinero porKilo;
  final Dinero recargoExpress;

  const TarifaBase({
    required this.porZona,
    required this.porKilo,
    required this.recargoExpress,
  });

  static const TarifaBase estandar = TarifaBase(
    porZona: <Zona, Dinero>{
      Zona.centro: Dinero(495, 'EUR'),
      Zona.norte: Dinero(595, 'EUR'),
      Zona.sur: Dinero(695, 'EUR'),
      Zona.internacional: Dinero(1495, 'EUR'),
    },
    porKilo: Dinero(75, 'EUR'),
    recargoExpress: Dinero(350, 'EUR'),
  );

  Dinero basePara(Zona zona) {
    // TODO: devuelve la tarifa base de la zona.
    throw UnimplementedError('Implementa basePara');
  }

  Dinero porPeso(Peso peso) {
    // TODO: multiplica el precio por kilo por los kilos facturables.
    throw UnimplementedError('Implementa porPeso');
  }
}

abstract class DecoradorPrecio {
  const DecoradorPrecio();

  Dinero aplicar(Envio envio, Dinero precio);
}

class CombustibleDecorador extends DecoradorPrecio {
  final Dinero recargo;

  const CombustibleDecorador([this.recargo = const Dinero(120, 'EUR')]);

  @override
  Dinero aplicar(Envio envio, Dinero precio) {
    // TODO: suma el recargo fijo al precio.
    throw UnimplementedError('Implementa el decorador de combustible');
  }
}

class SeguroDecorador extends DecoradorPrecio {
  final int porcentaje;

  const SeguroDecorador({this.porcentaje = 2});

  @override
  Dinero aplicar(Envio envio, Dinero precio) {
    // TODO: si el envío no está asegurado, devuelve el precio sin cambios.
    // Si lo está, suma el porcentaje indicado.
    throw UnimplementedError('Implementa el decorador de seguro');
  }
}

class CalculadoraTarifa {
  final TarifaBase tarifa;
  final Especificacion<Envio> cobertura;
  final List<DecoradorPrecio> decoradores;

  const CalculadoraTarifa({
    this.tarifa = TarifaBase.estandar,
    this.cobertura = const ZonaPermitida(<Zona>{
      Zona.centro,
      Zona.norte,
      Zona.sur,
    }),
    this.decoradores = const <DecoradorPrecio>[],
  });

  Result<Dinero> calcular(Envio envio) {
    // TODO: si no cumple la cobertura, devuelve Err('fuera_cobertura').
    // Suma base por zona, kilos y recargo express, y aplica los decoradores
    // en orden. Devuelve Ok con el total.
    throw UnimplementedError('Implementa el cálculo de la tarifa');
  }
}

// ---------------------------------------------------------------------------
// Caso de uso
// ---------------------------------------------------------------------------

class Cotizacion {
  final Direccion destino;
  final Peso peso;
  final bool express;
  final bool asegurado;
  final Dinero precio;

  const Cotizacion({
    required this.destino,
    required this.peso,
    required this.express,
    required this.asegurado,
    required this.precio,
  });

  @override
  String toString() => 'Cotización a $destino: ${precio.toString()} '
      '(${peso.toString()}, express: $express, asegurado: $asegurado)';
}

class ServicioEnvios {
  final CalculadoraTarifa calculadora;

  const ServicioEnvios({this.calculadora = const CalculadoraTarifa()});

  Result<Cotizacion> cotizar({
    required int pesoGramos,
    required String calle,
    required String codigoPostal,
    required Zona zona,
    bool express = false,
    bool asegurado = false,
  }) {
    // TODO: valida peso y dirección con sus smart constructors, propaga el
    // primer Err, construye el Envio, calcula la tarifa y envuelve el precio
    // en una Cotizacion con Ok. No lances excepciones por datos inválidos.
    throw UnimplementedError('Implementa la cotización');
  }
}
