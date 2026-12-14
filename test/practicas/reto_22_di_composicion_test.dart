import 'package:dart_poo_lab/practicas/solucion_22_di_composicion.dart';
import 'package:test/test.dart';

void main() {
  group('Reto 22 - Inyección de dependencias y composición', () {
    late RelojFijo reloj;
    late RepositorioPedidosEnMemoria repositorio;
    late NotificadorCaptura notificador;
    late ServicioPedidos servicio;

    setUp(() {
      reloj = RelojFijo(DateTime.utc(2026, 2, 3, 10));
      repositorio = RepositorioPedidosEnMemoria();
      notificador = NotificadorCaptura();
      servicio = ServicioPedidos(reloj, repositorio, notificador);
    });

    test('usa el reloj inyectado para la fecha de creación', () {
      final pedido = servicio.crear(id: 'p1', totalCentavos: 1500);

      expect(pedido.creadoEn, DateTime.utc(2026, 2, 3, 10));
    });

    test('guarda el pedido en el repositorio inyectado', () {
      final pedido = servicio.crear(id: 'p1', totalCentavos: 1500);

      expect(repositorio.buscar('p1'), same(pedido));
    });

    test('notifica la creación con el notificador inyectado', () {
      servicio.crear(id: 'p1', totalCentavos: 1500);

      expect(notificador.mensajes, hasLength(1));
      expect(notificador.mensajes.single, contains('p1'));
    });

    test('suma solo los pedidos del día del reloj', () {
      servicio.crear(id: 'p1', totalCentavos: 1000);
      servicio.crear(id: 'p2', totalCentavos: 500);
      repositorio.guardar(
        Pedido(
          id: 'ayer',
          totalCentavos: 9000,
          creadoEn: DateTime.utc(2026, 2, 2, 10),
        ),
      );

      expect(servicio.totalDelDia(), 1500);
    });

    test('rechaza totales no positivos', () {
      expect(
        () => servicio.crear(id: 'p1', totalCentavos: 0),
        throwsArgumentError,
      );
    });

    test('dos servicios con dependencias distintas no comparten estado', () {
      final otroRepo = RepositorioPedidosEnMemoria();
      final otro = ServicioPedidos(reloj, otroRepo, NotificadorCaptura());

      servicio.crear(id: 'p1', totalCentavos: 1000);
      otro.crear(id: 'p1', totalCentavos: 2500);

      expect(repositorio.buscar('p1')?.totalCentavos, 1000);
      expect(otroRepo.buscar('p1')?.totalCentavos, 2500);
    });
  });
}
