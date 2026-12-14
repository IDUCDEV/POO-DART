// Proyecto 09 - Rescate de código legacy
//
// Este archivo contiene el contrato compartido y la implementación de
// referencia refactorizada. El starter es una versión legacy funcional que
// cumple el mismo contrato pero acumula smells deliberados.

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

  Dinero operator -(Dinero otro) {
    _validarMoneda(otro);
    return Dinero(centavos - otro.centavos, moneda);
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

enum TipoCliente { normal, vip }

class Cliente {
  final String id;
  final String nombre;
  final TipoCliente tipo;

  const Cliente({
    required this.id,
    required this.nombre,
    this.tipo = TipoCliente.normal,
  });
}

class LineaFactura {
  final String descripcion;
  final int cantidad;
  final Dinero precioUnitario;

  const LineaFactura({
    required this.descripcion,
    required this.cantidad,
    required this.precioUnitario,
  });

  int get subtotalCentavos => cantidad * precioUnitario.centavos;
}

class Factura {
  final String numero;
  final Cliente cliente;
  final List<LineaFactura> lineas;
  final Dinero base;
  final Dinero descuento;
  final Dinero iva;
  final Dinero total;

  Factura({
    required this.numero,
    required this.cliente,
    required List<LineaFactura> lineas,
    required this.base,
    required this.descuento,
    required this.iva,
    required this.total,
  }) : lineas = List<LineaFactura>.unmodifiable(lineas);

  @override
  String toString() =>
      '$numero para ${cliente.nombre}: base $base, descuento $descuento, '
      'IVA $iva, total $total';
}

class FacturaException implements Exception {
  final String mensaje;

  const FacturaException(this.mensaje);

  @override
  String toString() => 'FacturaException: $mensaje';
}

/// Contrato que deben cumplir la versión legacy y la refactorizada.
abstract interface class MotorFacturacion {
  Factura emitir({
    required Cliente cliente,
    required List<LineaFactura> lineas,
  });

  Factura? buscar(String numero);
}

// ---------------------------------------------------------------------------
// Implementación de referencia refactorizada
// ---------------------------------------------------------------------------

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

class ConfiguracionFacturacion {
  final int ivaPorcentaje;
  final int descuentoVipPorcentaje;

  const ConfiguracionFacturacion({
    this.ivaPorcentaje = 21,
    this.descuentoVipPorcentaje = 10,
  });
}

class MotorFacturacionRefactorizado implements MotorFacturacion {
  final Reloj reloj;
  final ConfiguracionFacturacion configuracion;
  final Map<String, Factura> _facturas = <String, Factura>{};
  int _secuencia = 0;

  MotorFacturacionRefactorizado({
    Reloj? reloj,
    this.configuracion = const ConfiguracionFacturacion(),
  }) : reloj = reloj ?? const RelojSistema();

  @override
  Factura emitir({
    required Cliente cliente,
    required List<LineaFactura> lineas,
  }) {
    _validarCliente(cliente);
    _validarLineas(lineas);
    final base = _calcularBase(lineas);
    final descuento = _calcularDescuento(cliente, base);
    final neta = base - descuento;
    final iva = Dinero(
      neta.centavos * configuracion.ivaPorcentaje ~/ 100,
      base.moneda,
    );
    final factura = Factura(
      numero: _siguienteNumero(),
      cliente: cliente,
      lineas: lineas,
      base: base,
      descuento: descuento,
      iva: iva,
      total: neta + iva,
    );
    _facturas[factura.numero] = factura;
    return factura;
  }

  @override
  Factura? buscar(String numero) => _facturas[numero];

  void _validarCliente(Cliente cliente) {
    if (cliente.nombre.trim().isEmpty) {
      throw const FacturaException('El nombre del cliente es obligatorio');
    }
  }

  void _validarLineas(List<LineaFactura> lineas) {
    if (lineas.isEmpty) {
      throw const FacturaException('La factura necesita al menos una línea');
    }
    for (final linea in lineas) {
      if (linea.cantidad <= 0) {
        throw FacturaException('Cantidad inválida: ${linea.cantidad}');
      }
      if (linea.precioUnitario.centavos <= 0) {
        throw FacturaException(
          'Precio inválido: ${linea.precioUnitario.centavos}',
        );
      }
    }
  }

  Dinero _calcularBase(List<LineaFactura> lineas) {
    final centavos = lineas.fold<int>(
      0,
      (total, linea) => total + linea.subtotalCentavos,
    );
    return Dinero(centavos, 'EUR');
  }

  Dinero _calcularDescuento(Cliente cliente, Dinero base) {
    if (cliente.tipo != TipoCliente.vip) {
      return Dinero(0, base.moneda);
    }
    final centavos =
        base.centavos * configuracion.descuentoVipPorcentaje ~/ 100;
    return Dinero(centavos, base.moneda);
  }

  String _siguienteNumero() {
    _secuencia++;
    return 'FAC-${reloj.ahora().year}-$_secuencia';
  }
}
