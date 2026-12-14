import 'package:dart_poo_lab/proyectos/rescate_legacy.dart' as base;
import 'package:test/test.dart';

import '../../proyectos/09-rescate-codigo-legacy/starter/legacy.dart' as legacy;

void main() {
  base.Cliente cliente({base.TipoCliente tipo = base.TipoCliente.normal}) =>
      base.Cliente(id: 'c1', nombre: 'Ana', tipo: tipo);

  base.LineaFactura linea({
    int cantidad = 2,
    int centavos = 1000,
    String descripcion = 'Café',
  }) =>
      base.LineaFactura(
        descripcion: descripcion,
        cantidad: cantidad,
        precioUnitario: base.Dinero(centavos, 'EUR'),
      );

  /// Contrato único ejecutado contra las dos implementaciones.
  void contrato(String nombre, base.MotorFacturacion Function() crear) {
    group(nombre, () {
      test('emite una factura normal con IVA del 21%', () {
        // Arrange
        final motor = crear();

        // Act
        final factura = motor.emitir(cliente: cliente(), lineas: [linea()]);

        // Assert
        expect(factura.base, equals(const base.Dinero(2000, 'EUR')));
        expect(factura.descuento, equals(const base.Dinero(0, 'EUR')));
        expect(factura.iva, equals(const base.Dinero(420, 'EUR')));
        expect(factura.total, equals(const base.Dinero(2420, 'EUR')));
      });

      test('aplica un 10% de descuento antes del IVA a los VIP', () {
        // Arrange
        final motor = crear();

        // Act
        final factura = motor.emitir(
          cliente: cliente(tipo: base.TipoCliente.vip),
          lineas: [linea()],
        );

        // Assert
        expect(factura.descuento, equals(const base.Dinero(200, 'EUR')));
        expect(factura.iva, equals(const base.Dinero(378, 'EUR')));
        expect(factura.total, equals(const base.Dinero(2178, 'EUR')));
      });

      test('suma varias líneas y trunca el IVA', () {
        // Arrange
        final motor = crear();

        // Act
        final factura = motor.emitir(
          cliente: cliente(tipo: base.TipoCliente.vip),
          lineas: [
            linea(),
            linea(cantidad: 1, centavos: 500, descripcion: 'Té'),
          ],
        );

        // Assert
        expect(factura.base, equals(const base.Dinero(2500, 'EUR')));
        expect(factura.descuento, equals(const base.Dinero(250, 'EUR')));
        expect(factura.iva, equals(const base.Dinero(472, 'EUR')));
        expect(factura.total, equals(const base.Dinero(2722, 'EUR')));
      });

      test('trunca el IVA en lugar de redondear', () {
        // Arrange
        final motor = crear();

        // Act
        final factura = motor.emitir(
          cliente: cliente(),
          lineas: [linea(cantidad: 1, centavos: 99)],
        );

        // Assert
        expect(factura.iva, equals(const base.Dinero(20, 'EUR')));
        expect(factura.total, equals(const base.Dinero(119, 'EUR')));
      });

      test('un VIP con base pequeña puede tener descuento cero', () {
        // Arrange
        final motor = crear();

        // Act
        final factura = motor.emitir(
          cliente: cliente(tipo: base.TipoCliente.vip),
          lineas: [linea(cantidad: 1, centavos: 9)],
        );

        // Assert
        expect(factura.descuento, equals(const base.Dinero(0, 'EUR')));
      });

      test('rechaza una factura sin líneas', () {
        // Arrange
        final motor = crear();

        // Act & Assert
        expect(
          () => motor.emitir(cliente: cliente(), lineas: const []),
          throwsA(isA<base.FacturaException>()),
        );
      });

      test('rechaza cantidades y precios no positivos', () {
        // Arrange
        final motor = crear();

        // Act & Assert
        expect(
          () => motor.emitir(cliente: cliente(), lineas: [linea(cantidad: 0)]),
          throwsA(isA<base.FacturaException>()),
        );
        expect(
          () => motor.emitir(cliente: cliente(), lineas: [linea(centavos: 0)]),
          throwsA(isA<base.FacturaException>()),
        );
      });

      test('rechaza un cliente sin nombre', () {
        // Arrange
        final motor = crear();

        // Act & Assert
        expect(
          () => motor.emitir(
            cliente: const base.Cliente(id: 'c1', nombre: '  '),
            lineas: [linea()],
          ),
          throwsA(isA<base.FacturaException>()),
        );
      });

      test('numera de forma única y guarda la factura', () {
        // Arrange
        final motor = crear();
        final formato = RegExp(r'^FAC-\d{4}-\d+$');

        // Act
        final primera = motor.emitir(cliente: cliente(), lineas: [linea()]);
        final segunda = motor.emitir(cliente: cliente(), lineas: [linea()]);

        // Assert
        expect(primera.numero, matches(formato));
        expect(segunda.numero, matches(formato));
        expect(primera.numero, isNot(equals(segunda.numero)));
        expect(motor.buscar(primera.numero), same(primera));
        expect(motor.buscar('FAC-0000-999'), isNull);
      });

      test('copia las líneas y mantiene el invariante del total', () {
        // Arrange
        final motor = crear();
        final lineas = <base.LineaFactura>[linea()];

        // Act
        final factura = motor.emitir(cliente: cliente(), lineas: lineas);
        lineas.add(linea(descripcion: 'Añadida después'));

        // Assert
        expect(factura.lineas, hasLength(1));
        expect(
          factura.total,
          equals(factura.base - factura.descuento + factura.iva),
        );
      });

      test('dos motores no comparten facturas', () {
        // Arrange
        final primero = crear();
        final segundo = crear();

        // Act
        final factura = primero.emitir(cliente: cliente(), lineas: [linea()]);

        // Assert
        expect(primero.buscar(factura.numero), isNotNull);
        expect(segundo.buscar(factura.numero), isNull);
      });
    });
  }

  contrato(
    'starter legacy',
    legacy.MotorFacturacionLegacy.new,
  );
  contrato(
    'referencia refactorizada',
    () => base.MotorFacturacionRefactorizado(
      reloj: base.RelojFijo(DateTime(2026, 1, 1)),
    ),
  );

  group('Proyecto 09 - referencia refactorizada', () {
    test('usa el reloj inyectado en lugar de DateTime.now()', () {
      // Arrange
      final motor = base.MotorFacturacionRefactorizado(
        reloj: base.RelojFijo(DateTime(2031, 2, 3)),
      );

      // Act
      final factura = motor.emitir(cliente: cliente(), lineas: [linea()]);

      // Assert
      expect(factura.numero, equals('FAC-2031-1'));
    });

    test('permite configurar los porcentajes sin tocar el algoritmo', () {
      // Arrange
      final motor = base.MotorFacturacionRefactorizado(
        reloj: base.RelojFijo(DateTime(2026, 1, 1)),
        configuracion: const base.ConfiguracionFacturacion(
          ivaPorcentaje: 10,
          descuentoVipPorcentaje: 50,
        ),
      );

      // Act
      final factura = motor.emitir(
        cliente: cliente(tipo: base.TipoCliente.vip),
        lineas: [linea()],
      );

      // Assert
      expect(factura.descuento, equals(const base.Dinero(1000, 'EUR')));
      expect(factura.iva, equals(const base.Dinero(100, 'EUR')));
      expect(factura.total, equals(const base.Dinero(1100, 'EUR')));
    });
  });
}
