import 'package:dart_poo_lab/practicas/solucion_22_di_composicion.dart';

void main() {
  final reloj = RelojFijo(DateTime.utc(2026, 2, 3, 10));
  final repositorio = RepositorioPedidosEnMemoria();
  final notificador = NotificadorCaptura();
  final servicio = ServicioPedidos(reloj, repositorio, notificador);

  final primero = servicio.crear(id: 'p1', totalCentavos: 1500);
  servicio.crear(id: 'p2', totalCentavos: 2500);

  print('pedido creado: $primero');
  print('creado en: ${primero.creadoEn.toIso8601String()}');
  print('notificaciones: ${notificador.mensajes}');
  print('total del día: ${servicio.totalDelDia()} centavos');

  final otroRepo = RepositorioPedidosEnMemoria();
  final otroServicio = ServicioPedidos(reloj, otroRepo, NotificadorCaptura());
  otroServicio.crear(id: 'p9', totalCentavos: 900);
  print('estado independiente: ${otroRepo.todos().length} pedido(s)');
}
