import 'package:dart_poo_lab/proyectos/rescate_legacy.dart' as base;

/// Versión legacy funcional del motor de facturación.
///
/// Pasa el contrato desde el primer día. El reto es refactorizarla sin
/// cambiar su comportamiento y sin tocar los tests de contrato.
///
/// Los comentarios `SMELL` señalan los problemas que debes eliminar.
class MotorFacturacionLegacy implements base.MotorFacturacion {
  final Map<String, base.Factura> _facturas = <String, base.Factura>{};
  int _contador = 0;

  @override
  base.Factura emitir({
    required base.Cliente cliente,
    required List<base.LineaFactura> lineas,
  }) {
    // SMELL: método gigante que valida, calcula, numera, construye y guarda.
    if (cliente.nombre.trim().isEmpty) {
      throw const base.FacturaException('El nombre del cliente es obligatorio');
    }
    if (lineas.isEmpty) {
      throw const base.FacturaException(
        'La factura necesita al menos una línea',
      );
    }

    // SMELL: cálculo con primitivos y números mágicos.
    var total = 0;
    for (var i = 0; i < lineas.length; i++) {
      final linea = lineas[i];
      if (linea.cantidad < 1) {
        throw base.FacturaException('Cantidad inválida: ${linea.cantidad}');
      }
      if (linea.precioUnitario.centavos <= 0) {
        throw base.FacturaException(
          'Precio inválido: ${linea.precioUnitario.centavos}',
        );
      }
      total = total + (linea.cantidad * linea.precioUnitario.centavos);
    }

    // SMELL: ramas duplicadas para el descuento VIP.
    var descuento = 0;
    if (cliente.tipo == base.TipoCliente.vip) {
      descuento = total * 10 ~/ 100;
    } else {
      descuento = 0;
    }

    // SMELL: 21 y 100 son números mágicos; el IVA se calcula inline.
    final neto = total - descuento;
    final iva = neto * 21 ~/ 100;
    final granTotal = neto + iva;

    // SMELL: dependencia oculta de DateTime.now().
    final anio = DateTime.now().year;
    _contador = _contador + 1;

    // SMELL: numeración y persistencia mezcladas con el cálculo.
    final numero = 'FAC-$anio-$_contador';
    final factura = base.Factura(
      numero: numero,
      cliente: cliente,
      lineas: lineas,
      base: base.Dinero(total, 'EUR'),
      descuento: base.Dinero(descuento, 'EUR'),
      iva: base.Dinero(iva, 'EUR'),
      total: base.Dinero(granTotal, 'EUR'),
    );
    _facturas[numero] = factura;
    return factura;
  }

  @override
  base.Factura? buscar(String numero) => _facturas[numero];
}
