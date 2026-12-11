import 'package:dart_poo_lab/proyectos/capstone.dart';
import 'package:test/test.dart';

void main() {
  DateTime instante() => DateTime.utc(2026, 1, 1);

  ServicioBancario servicio({
    ComisionPolicy comision = const SinComision(),
    DateTime? ahora,
  }) =>
      ServicioBancario(
        reloj: RelojFijo(ahora ?? instante()),
        comision: comision,
      );

  Cuenta cuenta(String id, {int centavos = 0, String titular = 'Ana'}) =>
      Cuenta(
        id: CuentaId(id),
        titular: titular,
        saldoInicial: Dinero(centavos, 'EUR'),
      );

  group('Proyecto 06 - Capstone bancario', () {
    test('Dinero compara, suma y resta sin permitir negativos', () {
      // Arrange
      const cien = Dinero(100, 'EUR');
      const trescientos = Dinero(300, 'EUR');

      // Act & Assert
      expect(trescientos - cien, equals(const Dinero(200, 'EUR')));
      expect(cien + cien, equals(const Dinero(200, 'EUR')));
      expect(cien.compareTo(trescientos), lessThan(0));
      expect(cien.esPositivo, isTrue);
      expect(const Dinero(0, 'EUR').esCero, isTrue);
      expect(
        () => cien - trescientos,
        throwsA(isA<ArgumentError>()),
      );
    });

    test('Cuenta deposita, retira y valida montos y saldo', () {
      // Arrange
      final actual = cuenta('a', centavos: 1000);

      // Act
      actual.depositar(const Dinero(500, 'EUR'));
      final trasDeposito = actual.saldo;
      actual.retirar(const Dinero(1500, 'EUR'));

      // Assert
      expect(trasDeposito, equals(const Dinero(1500, 'EUR')));
      expect(actual.saldo, equals(const Dinero(0, 'EUR')));
      expect(
        () => actual.depositar(const Dinero(0, 'EUR')),
        throwsA(isA<MontoInvalidoException>()),
      );
      expect(
        () => actual.retirar(const Dinero(100, 'EUR')),
        throwsA(isA<SaldoInsuficienteException>()),
      );
    });

    test('una cuenta bloqueada no opera y puede reactivarse', () {
      // Arrange
      final actual = cuenta('a', centavos: 1000);

      // Act
      actual.bloquear();
      final estadoBloqueada = actual.estado;
      expect(
        () => actual.depositar(const Dinero(100, 'EUR')),
        throwsA(isA<CuentaNoOperativaException>()),
      );
      actual.activar();
      actual.depositar(const Dinero(100, 'EUR'));

      // Assert
      expect(estadoBloqueada, isA<CuentaBloqueada>());
      expect(actual.saldo, equals(const Dinero(1100, 'EUR')));
      expect(actual.saldo, equals(const Dinero(1100, 'EUR')));
    });

    test('solo se cierra una cuenta con saldo cero', () {
      // Arrange
      final conSaldo = cuenta('a', centavos: 100);
      final vacia = cuenta('b');

      // Act & Assert
      expect(
        conSaldo.cerrar,
        throwsA(isA<OperacionInvalidaException>()),
      );
      vacia.cerrar();
      expect(vacia.estado, isA<CuentaCerrada>());
      expect(vacia.operativa, isFalse);
      expect(
        vacia.activar,
        throwsA(isA<OperacionInvalidaException>()),
      );
    });

    test('el servicio rechaza cuentas duplicadas y desconocidas', () {
      // Arrange
      final banco = servicio()..registrarCuenta(cuenta('a', centavos: 100));

      // Act & Assert
      expect(
        () => banco.registrarCuenta(cuenta('a')),
        throwsA(isA<CuentaDuplicadaException>()),
      );
      expect(
        () => banco.cuenta(const CuentaId('nope')),
        throwsA(isA<CuentaNoEncontradaException>()),
      );
    });

    test('depósitos y retiros se registran en el historial', () {
      // Arrange
      final banco = servicio()..registrarCuenta(cuenta('a', centavos: 1000));

      // Act
      final deposito = banco.depositar(
        const CuentaId('a'),
        const Dinero(500, 'EUR'),
      );
      final retiro = banco.retirar(
        const CuentaId('a'),
        const Dinero(200, 'EUR'),
      );
      final historial = banco.historialDe(const CuentaId('a'));

      // Assert
      expect(deposito, isA<Deposito>());
      expect(retiro, isA<Retiro>());
      expect(historial, hasLength(2));
      expect(historial[0].tipo, equals('deposito'));
      expect(historial[1].tipo, equals('retiro'));
      expect(banco.cuenta(const CuentaId('a')).saldo,
          equals(const Dinero(1300, 'EUR')));
    });

    test('la transferencia aplica comisión y mueve el saldo', () {
      // Arrange
      final banco = servicio(comision: const ComisionPorcentaje(10))
        ..registrarCuenta(cuenta('a', centavos: 1000))
        ..registrarCuenta(cuenta('b'));

      // Act
      final movimiento = banco.transferir(
        const CuentaId('a'),
        const CuentaId('b'),
        const Dinero(200, 'EUR'),
      );

      // Assert
      expect(banco.calcularComision(const Dinero(200, 'EUR')),
          equals(const Dinero(20, 'EUR')));
      expect(movimiento.comision, equals(const Dinero(20, 'EUR')));
      expect(movimiento.totalDebitado, equals(const Dinero(220, 'EUR')));
      expect(banco.cuenta(const CuentaId('a')).saldo,
          equals(const Dinero(780, 'EUR')));
      expect(banco.cuenta(const CuentaId('b')).saldo,
          equals(const Dinero(200, 'EUR')));
      expect(banco.historialDe(const CuentaId('a')), hasLength(1));
      expect(banco.historialDe(const CuentaId('b')), hasLength(1));
    });

    test('no transfiere si el saldo no cubre monto más comisión', () {
      // Arrange
      final banco = servicio(comision: const ComisionPorcentaje(10))
        ..registrarCuenta(cuenta('a', centavos: 100))
        ..registrarCuenta(cuenta('b'));

      // Act & Assert
      expect(
        () => banco.transferir(
          const CuentaId('a'),
          const CuentaId('b'),
          const Dinero(100, 'EUR'),
        ),
        throwsA(isA<SaldoInsuficienteException>()),
      );
      expect(banco.cuenta(const CuentaId('a')).saldo,
          equals(const Dinero(100, 'EUR')));
      expect(banco.cuenta(const CuentaId('b')).saldo,
          equals(const Dinero(0, 'EUR')));
      expect(banco.historialDe(const CuentaId('a')), isEmpty);
    });

    test('la clave de idempotencia evita transferencias duplicadas', () {
      // Arrange
      final banco = servicio()
        ..registrarCuenta(cuenta('a', centavos: 1000))
        ..registrarCuenta(cuenta('b'));
      final primera = banco.transferir(
        const CuentaId('a'),
        const CuentaId('b'),
        const Dinero(300, 'EUR'),
        claveIdempotencia: 'k1',
      );

      // Act
      final segunda = banco.transferir(
        const CuentaId('a'),
        const CuentaId('b'),
        const Dinero(300, 'EUR'),
        claveIdempotencia: 'k1',
      );

      // Assert
      expect(segunda.id, equals(primera.id));
      expect(banco.cuenta(const CuentaId('a')).saldo,
          equals(const Dinero(700, 'EUR')));
      expect(banco.cuenta(const CuentaId('b')).saldo,
          equals(const Dinero(300, 'EUR')));
      expect(banco.movimientoIdempotente('k1'), same(primera));
    });

    test('rechaza transferencias inválidas', () {
      // Arrange
      final banco = servicio()..registrarCuenta(cuenta('a', centavos: 1000));

      // Act & Assert
      expect(
        () => banco.transferir(
          const CuentaId('a'),
          const CuentaId('a'),
          const Dinero(100, 'EUR'),
        ),
        throwsA(isA<OperacionInvalidaException>()),
      );
      expect(
        () => banco.transferir(
          const CuentaId('a'),
          const CuentaId('b'),
          const Dinero(100, 'EUR'),
        ),
        throwsA(isA<CuentaNoEncontradaException>()),
      );
      banco.registrarCuenta(cuenta('b'));
      expect(
        () => banco.transferir(
          const CuentaId('a'),
          const CuentaId('b'),
          const Dinero(0, 'EUR'),
        ),
        throwsA(isA<MontoInvalidoException>()),
      );
    });

    test('los movimientos hacen round-trip JSON polimórfico', () {
      // Arrange
      final banco = servicio()
        ..registrarCuenta(cuenta('a', centavos: 1000))
        ..registrarCuenta(cuenta('b'));
      final movimientos = <Movimiento>[
        banco.depositar(const CuentaId('a'), const Dinero(100, 'EUR')),
        banco.retirar(const CuentaId('a'), const Dinero(50, 'EUR')),
        banco.transferir(
          const CuentaId('a'),
          const CuentaId('b'),
          const Dinero(200, 'EUR'),
        ),
      ];

      // Act & Assert
      for (final movimiento in movimientos) {
        final recuperado = Movimiento.fromJson(movimiento.toJson());
        expect(recuperado.runtimeType, equals(movimiento.runtimeType));
        expect(recuperado.id, equals(movimiento.id));
        expect(recuperado.fecha, equals(movimiento.fecha));
        expect(recuperado.toJson(), equals(movimiento.toJson()));
      }
    });

    test('rechaza JSON inválido de movimientos', () {
      // Act & Assert
      expect(
        () => Movimiento.fromJson(<String, Object?>{'tipo': 'desconocido'}),
        throwsA(isA<FormatException>()),
      );
      expect(
        () => Movimiento.fromJson(<String, Object?>{'tipo': 'deposito'}),
        throwsA(isA<FormatException>()),
      );
      expect(
        () => Movimiento.fromJson(<String, Object?>{
          'tipo': 'deposito',
          'id': 'MOV-1',
          'fecha': '2026-01-01T00:00:00.000Z',
          'monto': -1,
          'moneda': 'EUR',
          'cuentaId': 'a',
        }),
        throwsA(isA<FormatException>()),
      );
    });
  });
}
