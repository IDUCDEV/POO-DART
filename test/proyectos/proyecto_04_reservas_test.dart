import 'package:dart_poo_lab/proyectos/reservas.dart';
import 'package:test/test.dart';

void main() {
  DateTime dia(int numero) => DateTime.utc(2026, 3, numero);

  Recurso cabana() => const Recurso(
        id: 'r1',
        nombre: 'Cabaña',
        precioNoche: Dinero(10000, 'EUR'),
      );

  MotorReservas motor({PoliticaPrecio? precio, PoliticaReembolso? reembolso}) {
    return MotorReservas(
      precio: precio ?? const PrecioBase(),
      reembolso: reembolso ?? const ReembolsoEscalonado(),
    )..registrarRecurso(cabana());
  }

  group('Proyecto 04 - Motor de reservas', () {
    test('RangoFechas calcula noches y asegura un rango válido', () {
      // Arrange
      final rango = RangoFechas(dia(1), dia(4));

      // Act & Assert
      expect(rango.noches, equals(3));
      expect(rango.contiene(dia(1)), isTrue);
      expect(rango.contiene(dia(3)), isTrue);
      expect(rango.contiene(dia(4)), isFalse);
      expect(
        () => RangoFechas(dia(4), dia(1)),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('solapamiento excluye rangos adyacentes', () {
      // Arrange
      final base = RangoFechas(dia(1), dia(4));

      // Act & Assert
      expect(base.solapaCon(RangoFechas(dia(2), dia(3))), isTrue);
      expect(base.solapaCon(RangoFechas(dia(4), dia(6))), isFalse);
      expect(base.solapaCon(RangoFechas(dia(1), dia(4))), isTrue);
    });

    test('PrecioBase multiplica precio noche por noches', () {
      // Arrange
      final rango = RangoFechas(dia(1), dia(4));
      final recursoActual = cabana();

      // Act
      final total = const PrecioBase().calcular(recursoActual, rango);

      // Assert
      expect(total, equals(const Dinero(30000, 'EUR')));
    });

    test('PrecioTemporadaAlta recarga solo las noches en temporada', () {
      // Arrange
      final politica = PrecioTemporadaAlta(
        temporada: RangoFechas(dia(2), dia(3)),
        recargoPorcentaje: 50,
      );
      final rango = RangoFechas(dia(1), dia(4));

      // Act
      final total = politica.calcular(cabana(), rango);

      // Assert
      // 1 noche base (10000) + 1 noche +50% (15000) + 1 noche base (10000)
      expect(total, equals(const Dinero(35000, 'EUR')));
    });

    test('reservar crea una reserva con precio calculado', () {
      // Arrange
      final motorReservas = motor();

      // Act
      final reserva = motorReservas.reservar('r1', RangoFechas(dia(1), dia(4)));

      // Assert
      expect(reserva.id, equals('R1'));
      expect(reserva.total, equals(const Dinero(30000, 'EUR')));
      expect(motorReservas.reservasDe('r1'), hasLength(1));
      expect(motorReservas.reserva('R1'), same(reserva));
    });

    test('no permite solapar reservas del mismo recurso', () {
      // Arrange
      final motorReservas = motor()
        ..reservar('r1', RangoFechas(dia(1), dia(4)));

      // Act & Assert
      expect(
        () => motorReservas.reservar('r1', RangoFechas(dia(3), dia(6))),
        throwsA(isA<NoDisponibleException>()),
      );
      expect(
        motorReservas.estaDisponible('r1', RangoFechas(dia(4), dia(6))),
        isTrue,
      );
    });

    test('rechaza recursos inexistentes', () {
      // Arrange
      final motorReservas = motor();

      // Act & Assert
      expect(
        () => motorReservas.reservar('nope', RangoFechas(dia(1), dia(2))),
        throwsA(isA<RecursoNoEncontradoException>()),
      );
    });

    test('clave de idempotencia devuelve la misma reserva', () {
      // Arrange
      final motorReservas = motor();
      final rango = RangoFechas(dia(1), dia(4));

      // Act
      final primera =
          motorReservas.reservar('r1', rango, claveIdempotencia: 'k1');
      final segunda =
          motorReservas.reservar('r1', rango, claveIdempotencia: 'k1');

      // Assert
      expect(segunda.id, equals(primera.id));
      expect(motorReservas.reservasDe('r1'), hasLength(1));
    });

    test('cancelar con antelación suficiente reembolsa el total', () {
      // Arrange
      final motorReservas = motor();
      final reserva =
          motorReservas.reservar('r1', RangoFechas(dia(10), dia(13)));

      // Act
      final reembolso = motorReservas.cancelar(reserva.id, ahora: dia(1));

      // Assert
      expect(reembolso, equals(reserva.total));
      expect(reserva.cancelada, isTrue);
    });

    test('cancelar con poca antelación reembolsa la mitad', () {
      // Arrange
      final motorReservas = motor();
      final reserva =
          motorReservas.reservar('r1', RangoFechas(dia(10), dia(13)));

      // Act
      final reembolso = motorReservas.cancelar(reserva.id, ahora: dia(9));

      // Assert
      expect(reembolso, equals(const Dinero(15000, 'EUR')));
    });

    test('una reserva cancelada libera el rango', () {
      // Arrange
      final motorReservas = motor();
      final rango = RangoFechas(dia(1), dia(4));
      final reserva = motorReservas.reservar('r1', rango);
      motorReservas.cancelar(reserva.id, ahora: dia(1));

      // Act
      final nueva = motorReservas.reservar('r1', rango);

      // Assert
      expect(nueva.id, isNot(equals(reserva.id)));
      expect(motorReservas.estaDisponible('r1', rango), isFalse);
    });

    test('cancelar dos veces o una reserva inexistente falla', () {
      // Arrange
      final motorReservas = motor();
      final reserva =
          motorReservas.reservar('r1', RangoFechas(dia(10), dia(13)));
      motorReservas.cancelar(reserva.id, ahora: dia(1));

      // Act & Assert
      expect(
        () => motorReservas.cancelar(reserva.id, ahora: dia(1)),
        throwsA(isA<ReservaException>()),
      );
      expect(
        () => motorReservas.cancelar('R999', ahora: dia(1)),
        throwsA(isA<ReservaNoEncontradaException>()),
      );
    });

    test('la reserva hace round-trip JSON conservando el estado', () {
      // Arrange
      final reserva = Reserva(
        id: 'R1',
        recursoId: 'r1',
        rango: RangoFechas(dia(1), dia(4)),
        total: const Dinero(30000, 'EUR'),
      )..marcarCancelada();

      // Act
      final recuperada = Reserva.fromJson(reserva.toJson());

      // Assert
      expect(recuperada.id, equals('R1'));
      expect(recuperada.rango, equals(reserva.rango));
      expect(recuperada.total, equals(reserva.total));
      expect(recuperada.cancelada, isTrue);
    });

    test('rechaza JSON de reserva inválido', () {
      // Act & Assert
      expect(
        () => Reserva.fromJson(<String, Object?>{'id': 'R1'}),
        throwsA(isA<FormatException>()),
      );
      expect(
        () => Reserva.fromJson(<String, Object?>{
          'id': 'R1',
          'recursoId': 'r1',
          'inicio': '2026-03-04T00:00:00.000Z',
          'fin': '2026-03-01T00:00:00.000Z',
          'total': 100,
          'moneda': 'EUR',
          'cancelada': false,
        }),
        throwsA(isA<FormatException>()),
      );
    });
  });
}
