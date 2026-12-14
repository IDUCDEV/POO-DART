import 'package:dart_poo_lab/proyectos/suscripciones.dart';
import 'package:test/test.dart';

void main() {
  final plan = Plan(
    id: 'pro',
    nombre: 'Plan Pro',
    precioMensual: Dinero(999, 'EUR'),
  );

  DateTime dia(int numero) => DateTime.utc(2026, 1, numero);

  ContenedorSuscripciones contenedor({
    bool pagoAprobado = true,
    DateTime? ahora,
  }) =>
      ContenedorSuscripciones.pruebas(
        pagoAprobado: pagoAprobado,
        reloj: RelojFijo(ahora ?? dia(1)),
      );

  group('Proyecto 07 - Servicio de suscripciones', () {
    test('el alta cobra, guarda, notifica y usa el reloj inyectado', () {
      // Arrange
      final c = contenedor();

      // Act
      final suscripcion = c.servicio.alta(clienteId: 'c1', plan: plan);

      // Assert
      expect(suscripcion.id, equals('S1'));
      expect(suscripcion.estado, equals(EstadoSuscripcion.activa));
      expect(suscripcion.inicio, equals(dia(1)));
      expect(suscripcion.fin, equals(DateTime.utc(2026, 1, 31)));
      expect(c.repositorio.buscar('S1'), same(suscripcion));
      expect(
        (c.pasarela as PasarelaEnMemoria).cobros.single.importe,
        equals(plan.precioMensual),
      );
      expect(
        (c.notificador as NotificadorEnMemoria).mensajes.single.destino,
        equals('c1'),
      );
    });

    test('un pago rechazado no crea ni guarda la suscripción', () {
      // Arrange
      final c = contenedor(pagoAprobado: false);

      // Act & Assert
      expect(
        () => c.servicio.alta(clienteId: 'c1', plan: plan),
        throwsA(isA<PagoRechazadoException>()),
      );
      expect(c.repositorio.listar(), isEmpty);
      expect((c.notificador as NotificadorEnMemoria).mensajes, isEmpty);
      expect((c.pasarela as PasarelaEnMemoria).cobros, hasLength(1));
    });

    test('el alta rechaza clientes vacíos antes de cobrar', () {
      // Arrange
      final c = contenedor();

      // Act & Assert
      expect(
        () => c.servicio.alta(clienteId: '  ', plan: plan),
        throwsA(isA<ArgumentError>()),
      );
      expect((c.pasarela as PasarelaEnMemoria).cobros, isEmpty);
    });

    test('renovar cobra y extiende desde el fin vigente', () {
      // Arrange
      final c = contenedor();
      final suscripcion = c.servicio.alta(clienteId: 'c1', plan: plan);
      final reloj = c.reloj as RelojFijo;
      reloj.avanzar(const Duration(days: 10));

      // Act
      final renovada = c.servicio.renovar(suscripcion.id);

      // Assert
      expect(renovada.fin, equals(DateTime.utc(2026, 3, 2)));
      expect((c.pasarela as PasarelaEnMemoria).cobros, hasLength(2));
      expect((c.notificador as NotificadorEnMemoria).mensajes, hasLength(2));
    });

    test('renovar una suscripción vencida parte desde el momento actual', () {
      // Arrange
      final c = contenedor();
      final suscripcion = c.servicio.alta(clienteId: 'c1', plan: plan);
      final reloj = c.reloj as RelojFijo;
      reloj.avanzar(const Duration(days: 40));

      // Act
      final renovada = c.servicio.renovar(suscripcion.id);

      // Assert
      expect(renovada.fin, equals(DateTime.utc(2026, 3, 12)));
      expect(renovada.estado, equals(EstadoSuscripcion.activa));
    });

    test('cancelar cambia el estado y no permite doble cancelación', () {
      // Arrange
      final c = contenedor();
      final suscripcion = c.servicio.alta(clienteId: 'c1', plan: plan);

      // Act
      c.servicio.cancelar(suscripcion.id);

      // Assert
      expect(suscripcion.cancelada, isTrue);
      expect(
        () => c.servicio.cancelar(suscripcion.id),
        throwsA(isA<TransicionInvalidaException>()),
      );
      expect(
        () => c.servicio.renovar(suscripcion.id),
        throwsA(isA<TransicionInvalidaException>()),
      );
    });

    test('cancelar dos veces no vuelve a notificar', () {
      // Arrange
      final c = contenedor();
      final suscripcion = c.servicio.alta(clienteId: 'c1', plan: plan);
      c.servicio.cancelar(suscripcion.id);

      // Act & Assert
      expect(
        () => c.servicio.cancelar(suscripcion.id),
        throwsA(isA<TransicionInvalidaException>()),
      );
      expect((c.notificador as NotificadorEnMemoria).mensajes, hasLength(2));
    });

    test('vencidas marca solo las activas fuera de periodo', () {
      // Arrange
      final c = contenedor();
      final vigente = c.servicio.alta(clienteId: 'c1', plan: plan);
      final reloj = c.reloj as RelojFijo;
      reloj.avanzar(const Duration(days: 31));
      final nueva = c.servicio.alta(clienteId: 'c2', plan: plan);
      final cancelada = c.servicio.alta(clienteId: 'c3', plan: plan);
      c.servicio.cancelar(cancelada.id);

      // Act
      final vencidas = c.servicio.vencidas();

      // Assert
      expect(vencidas, hasLength(1));
      expect(vencidas.single.id, equals(vigente.id));
      expect(vigente.estado, equals(EstadoSuscripcion.vencida));
      expect(nueva.estado, equals(EstadoSuscripcion.activa));
      expect(cancelada.estado, equals(EstadoSuscripcion.cancelada));
    });

    test('buscar una suscripción inexistente falla con dominio', () {
      // Arrange
      final c = contenedor();

      // Act & Assert
      expect(
        () => c.servicio.renovar('S999'),
        throwsA(isA<SuscripcionNoEncontradaException>()),
      );
      expect(
        () => c.servicio.cancelar('S999'),
        throwsA(isA<SuscripcionNoEncontradaException>()),
      );
    });

    test('dos adaptadores distintos no comparten estado', () {
      // Arrange
      final primero = contenedor();
      final segundo = contenedor();

      // Act
      primero.servicio.alta(clienteId: 'c1', plan: plan);

      // Assert
      expect(primero.repositorio.listar(), hasLength(1));
      expect(segundo.repositorio.listar(), isEmpty);
      expect(primero.servicio, isNot(same(segundo.servicio)));
      expect(primero.pasarela, isNot(same(segundo.pasarela)));
    });

    test('el repositorio filtra suscripciones por cliente', () {
      // Arrange
      final c = contenedor();
      c.servicio.alta(clienteId: 'c1', plan: plan);
      c.servicio.alta(clienteId: 'c1', plan: plan);
      c.servicio.alta(clienteId: 'c2', plan: plan);

      // Act
      final deC1 = c.repositorio.porCliente('c1');

      // Assert
      expect(deC1, hasLength(2));
      expect(
          deC1.every((suscripcion) => suscripcion.clienteId == 'c1'), isTrue);
    });
  });
}
