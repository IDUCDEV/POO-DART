import 'dart:io';

import 'package:dart_poo_lab/practicas/solucion_25_patrones_estructurales.dart'
    as base;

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

  const caro = base.Pedido(id: 'p1', totalCentavos: 5000, express: true);
  const barato = base.Pedido(id: 'p2', totalCentavos: 500);

  comprobar('PedidoMayorA compara el total con el umbral', () {
    const especificacion = entrega.PedidoMayorA(1000);
    return especificacion.esSatisfechaPor(caro) &&
        !especificacion.esSatisfechaPor(barato);
  });

  comprobar('PedidoExpress detecta el envío express', () {
    const especificacion = entrega.PedidoExpress();
    return especificacion.esSatisfechaPor(caro) &&
        !especificacion.esSatisfechaPor(barato);
  });

  comprobar('las especificaciones se componen con y/no', () {
    final especificacion =
        const entrega.PedidoMayorA(1000).y(const entrega.PedidoExpress());
    return especificacion.esSatisfechaPor(caro) &&
        !especificacion.esSatisfechaPor(barato) &&
        especificacion.no().esSatisfechaPor(barato);
  });

  comprobar('la caché evita la segunda consulta al interno', () {
    final interno = base.RepositorioPedidosEnMemoria();
    final cache = entrega.RepositorioConCache(interno);
    interno.guardar(caro);
    cache.buscar('p1');
    final pedido = cache.buscar('p1');
    return pedido?.id == 'p1' && interno.consultas == 1;
  });

  comprobar('la caché también recuerda los resultados ausentes', () {
    final interno = base.RepositorioPedidosEnMemoria();
    final cache = entrega.RepositorioConCache(interno);
    cache.buscar('no-existe');
    final pedido = cache.buscar('no-existe');
    return pedido == null && interno.consultas == 1;
  });

  comprobar('guardar invalida la caché del pedido', () {
    final interno = base.RepositorioPedidosEnMemoria();
    final cache = entrega.RepositorioConCache(interno);
    interno.guardar(caro);
    cache.buscar('p1');
    cache.guardar(const base.Pedido(id: 'p1', totalCentavos: 7000));
    final pedido = cache.buscar('p1');
    return pedido?.totalCentavos == 7000 && interno.consultas == 2;
  });

  if (fallos.isEmpty) {
    print('OK: entrega 25 completa.');
    return;
  }

  print('FALLOS en la entrega 25:');
  for (final fallo in fallos) {
    print('- $fallo');
  }
  exitCode = 1;
}
