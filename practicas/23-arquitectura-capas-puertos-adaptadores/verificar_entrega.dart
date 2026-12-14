import 'dart:io';

import 'package:dart_poo_lab/practicas/solucion_23_arquitectura_puertos.dart'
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

  comprobar('la entrada crea el producto', () {
    final repositorio = base.RepositorioInventarioEnMemoria();
    final servicio = entrega.ServicioInventario(repositorio);
    final producto = servicio.registrarEntrada(
      sku: 'sku-1',
      nombre: 'Teclado',
      cantidad: 3,
    );
    return producto.stock == 3 && repositorio.buscar('sku-1') != null;
  });

  comprobar('la entrada acumula stock', () {
    final servicio = entrega.ServicioInventario(
      base.RepositorioInventarioEnMemoria(),
    );
    servicio.registrarEntrada(sku: 'sku-1', nombre: 'Teclado', cantidad: 3);
    final producto = servicio.registrarEntrada(
      sku: 'sku-1',
      nombre: 'Teclado',
      cantidad: 2,
    );
    return producto.stock == 5;
  });

  comprobar('la salida reduce stock', () {
    final servicio = entrega.ServicioInventario(
      base.RepositorioInventarioEnMemoria(),
    );
    servicio.registrarEntrada(sku: 'sku-1', nombre: 'Teclado', cantidad: 5);
    return servicio.registrarSalida(sku: 'sku-1', cantidad: 2).stock == 3;
  });

  comprobar('la salida sin stock lanza StateError', () {
    final servicio = entrega.ServicioInventario(
      base.RepositorioInventarioEnMemoria(),
    );
    servicio.registrarEntrada(sku: 'sku-1', nombre: 'Teclado', cantidad: 1);
    try {
      servicio.registrarSalida(sku: 'sku-1', cantidad: 2);
      return false;
    } on StateError {
      return true;
    }
  });

  comprobar('conStockBajo filtra por umbral', () {
    final servicio = entrega.ServicioInventario(
      base.RepositorioInventarioEnMemoria(),
    );
    servicio.registrarEntrada(sku: 'a', nombre: 'A', cantidad: 1);
    servicio.registrarEntrada(sku: 'b', nombre: 'B', cantidad: 10);
    final bajos = servicio.conStockBajo(2).map((p) => p.sku).toList();
    return bajos.length == 1 && bajos.single == 'a';
  });

  comprobar('rechaza cantidades no positivas', () {
    final servicio = entrega.ServicioInventario(
      base.RepositorioInventarioEnMemoria(),
    );
    try {
      servicio.registrarEntrada(sku: 'sku-1', nombre: 'Teclado', cantidad: 0);
      return false;
    } on ArgumentError {
      return true;
    }
  });

  if (fallos.isEmpty) {
    print('OK: entrega 23 completa.');
    return;
  }

  print('FALLOS en la entrega 23:');
  for (final fallo in fallos) {
    print('- $fallo');
  }
  exitCode = 1;
}
