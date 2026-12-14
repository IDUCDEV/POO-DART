// Proyecto 08 - Motor de tarifas de envío
//
// Los datos inválidos no lanzan excepciones: se modelan con `Result` y
// `Fallo`. Las reglas se combinan con `Especificacion` y el precio se
// enriquece con decoradores.

/// Resultado explícito de una operación que puede fallar.
sealed class Result<T> {
  const Result();

  bool get esOk => this is Ok<T>;

  Fallo? get fallo => switch (this) {
        Ok<T>() => null,
        Err<T>(:final fallo) => fallo,
      };

  T getOrElse(T alterno) => switch (this) {
        Ok<T>(:final valor) => valor,
        Err<T>() => alterno,
      };

  Result<R> map<R>(R Function(T valor) transformar) => switch (this) {
        Ok<T>(:final valor) => Ok<R>(transformar(valor)),
        Err<T>(:final fallo) => Err<R>(fallo),
      };

  Result<R> flatMap<R>(Result<R> Function(T valor) transformar) =>
      switch (this) {
        Ok<T>(:final valor) => transformar(valor),
        Err<T>(:final fallo) => Err<R>(fallo),
      };

  R fold<R>({
    required R Function(T valor) ok,
    required R Function(Fallo fallo) err,
  }) =>
      switch (this) {
        Ok<T>(:final valor) => ok(valor),
        Err<T>(:final fallo) => err(fallo),
      };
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
    if (gramos <= 0) {
      return const Err(
        Fallo('peso_invalido', 'El peso debe ser mayor que cero',
            campo: 'peso'),
      );
    }
    if (gramos > maximoGramos) {
      return Err(
        Fallo(
          'peso_excesivo',
          'El peso máximo es de $maximoGramos g',
          campo: 'peso',
        ),
      );
    }
    return Ok(Peso._(gramos));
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
    final calleLimpia = calle.trim();
    if (calleLimpia.isEmpty) {
      return const Err(
        Fallo('calle_vacia', 'La calle es obligatoria', campo: 'calle'),
      );
    }
    if (!RegExp(r'^\d{5}$').hasMatch(codigoPostal)) {
      return const Err(
        Fallo(
          'cp_invalido',
          'El código postal debe tener 5 dígitos',
          campo: 'codigoPostal',
        ),
      );
    }
    return Ok(
      Direccion._(
        calle: calleLimpia,
        codigoPostal: codigoPostal,
        zona: zona,
      ),
    );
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
  bool es(T valor) => izquierda.es(valor) && derecha.es(valor);
}

class _O<T> extends Especificacion<T> {
  final Especificacion<T> izquierda;
  final Especificacion<T> derecha;

  const _O(this.izquierda, this.derecha);

  @override
  bool es(T valor) => izquierda.es(valor) || derecha.es(valor);
}

class _No<T> extends Especificacion<T> {
  final Especificacion<T> especificacion;

  const _No(this.especificacion);

  @override
  bool es(T valor) => !especificacion.es(valor);
}

class Predicado<T> extends Especificacion<T> {
  final bool Function(T valor) prueba;

  const Predicado(this.prueba);

  @override
  bool es(T valor) => prueba(valor);
}

class PesoMaximo extends Especificacion<Envio> {
  final int gramos;

  const PesoMaximo(this.gramos);

  @override
  bool es(Envio valor) => valor.peso.gramos <= gramos;
}

class ZonaPermitida extends Especificacion<Envio> {
  final Set<Zona> zonas;

  const ZonaPermitida(this.zonas);

  @override
  bool es(Envio valor) => zonas.contains(valor.zona);
}

class EsExpress extends Especificacion<Envio> {
  const EsExpress();

  @override
  bool es(Envio valor) => valor.express;
}

class EsAsegurado extends Especificacion<Envio> {
  const EsAsegurado();

  @override
  bool es(Envio valor) => valor.asegurado;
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

  Dinero basePara(Zona zona) =>
      porZona[zona] ?? (throw ArgumentError('Zona sin tarifa: $zona'));

  Dinero porPeso(Peso peso) => porKilo * peso.kilosFacturables;
}

abstract class DecoradorPrecio {
  const DecoradorPrecio();

  Dinero aplicar(Envio envio, Dinero precio);
}

class CombustibleDecorador extends DecoradorPrecio {
  final Dinero recargo;

  const CombustibleDecorador([this.recargo = const Dinero(120, 'EUR')]);

  @override
  Dinero aplicar(Envio envio, Dinero precio) => precio + recargo;
}

class SeguroDecorador extends DecoradorPrecio {
  final int porcentaje;

  const SeguroDecorador({this.porcentaje = 2});

  @override
  Dinero aplicar(Envio envio, Dinero precio) {
    if (!envio.asegurado) {
      return precio;
    }
    final recargo = Dinero(precio.centavos * porcentaje ~/ 100, precio.moneda);
    return precio + recargo;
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
    if (!cobertura.es(envio)) {
      return const Err(
        Fallo('fuera_cobertura', 'La zona no está cubierta'),
      );
    }
    var total = tarifa.basePara(envio.zona) + tarifa.porPeso(envio.peso);
    if (envio.express) {
      total = total + tarifa.recargoExpress;
    }
    for (final decorador in decoradores) {
      total = decorador.aplicar(envio, total);
    }
    return Ok(total);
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
    final peso = Peso.crear(pesoGramos);
    if (peso case Err<Peso>(:final fallo)) {
      return Err<Cotizacion>(fallo);
    }
    final pesoValido = (peso as Ok<Peso>).valor;
    final direccion = Direccion.crear(
      calle: calle,
      codigoPostal: codigoPostal,
      zona: zona,
    );
    if (direccion case Err<Direccion>(:final fallo)) {
      return Err<Cotizacion>(fallo);
    }
    final direccionValida = (direccion as Ok<Direccion>).valor;
    final envio = Envio(
      destino: direccionValida,
      peso: pesoValido,
      express: express,
      asegurado: asegurado,
    );
    return calculadora.calcular(envio).map(
          (precio) => Cotizacion(
            destino: direccionValida,
            peso: pesoValido,
            express: express,
            asegurado: asegurado,
            precio: precio,
          ),
        );
  }
}
