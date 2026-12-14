import 'dart:io';

import 'package:dart_poo_lab/practicas/solucion_22_di_composicion.dart' as base;

import 'entrega.dart' as entrega;

void main() {
  final fallos = <String>[];

  void comprobar(String nombre, bool Function() prueba) {
    try {
      if (!prueba()) {
        fallos.add(nombre);
      }
    } catch (error) {
      fallos.add('$nombre -> $error');
    }
  }

  final reloj = base.RelojFijo(DateTime.utc(2026, 2, 3, 10));

  comprobar('usa el reloj inyectado para la fecha', () {
    final repositorio = base.RepositorioPedidosEnMemoria();
    final servicio = entrega.ServicioPedidos(
      reloj,
      repositorio,
      base.NotificadorCaptura(),
    );
    final pedido = servicio.crear(id: 'p1', totalCentavos: 1500);
    return pedido.creadoEn == DateTime.utc(2026, 2, 3, 10);
  });

  comprobar('guarda el pedido en el repositorio inyectado', () {
    final repositorio = base.RepositorioPedidosEnMemoria();
    final servicio = entrega.ServicioPedidos(
      reloj,
      repositorio,
      base.NotificadorCaptura(),
    );
    final pedido = servicio.crear(id: 'p2', totalCentavos: 1500);
    return identical(repositorio.buscar('p2'), pedido);
  });

  comprobar('notifica la creación', () {
    final notificador = base.NotificadorCaptura();
    final servicio = entrega.ServicioPedidos(
      reloj,
      base.RepositorioPedidosEnMemoria(),
      notificador,
    );
    servicio.crear(id: 'p3', totalCentavos: 1500);
    return notificador.mensajes.length == 1 &&
        notificador.mensajes.single.contains('p3');
  });

  comprobar('suma solo los pedidos del día', () {
    final repositorio = base.RepositorioPedidosEnMemoria();
    final servicio = entrega.ServicioPedidos(
      reloj,
      repositorio,
      base.NotificadorCaptura(),
    );
    servicio.crear(id: 'p4', totalCentavos: 1000);
    servicio.crear(id: 'p5', totalCentavos: 500);
    repositorio.guardar(
      base.Pedido(
        id: 'ayer',
        totalCentavos: 9000,
        creadoEn: DateTime.utc(2026, 2, 2, 10),
      ),
    );
    return servicio.totalDelDia() == 1500;
  });

  comprobar('rechaza totales no positivos', () {
    final servicio = entrega.ServicioPedidos(
      reloj,
      base.RepositorioPedidosEnMemoria(),
      base.NotificadorCaptura(),
    );
    try {
      servicio.crear(id: 'p6', totalCentavos: 0);
      return false;
    } on ArgumentError {
      return true;
    }
  });

  if (fallos.isEmpty) {
    print('OK: entrega 22 completa.');
    return;
  }

  print('FALLOS en la entrega 22:');
  for (final fallo in fallos) {
    print('- $fallo');
  }
  exitCode = 1;
}
