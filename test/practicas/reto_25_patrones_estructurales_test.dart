import 'package:dart_poo_lab/practicas/solucion_25_patrones_estructurales.dart';
import 'package:test/test.dart';

void main() {
  group('Reto 25 - Patrones estructurales y de comportamiento', () {
    group('Especificaciones', () {
      const caro = Pedido(id: 'p1', totalCentavos: 5000);
      const barato = Pedido(id: 'p2', totalCentavos: 500);
      const express = Pedido(
        id: 'p3',
        totalCentavos: 5000,
        express: true,
      );

      test('PedidoMayorA filtra por umbral', () {
        const especificacion = PedidoMayorA(1000);

        expect(especificacion.esSatisfechaPor(caro), isTrue);
        expect(especificacion.esSatisfechaPor(barato), isFalse);
      });

      test('PedidoExpress comprueba el envío', () {
        const especificacion = PedidoExpress();

        expect(especificacion.esSatisfechaPor(express), isTrue);
        expect(especificacion.esSatisfechaPor(caro), isFalse);
      });

      test('y compone ambas condiciones', () {
        final especificacion =
            const PedidoMayorA(1000).y(const PedidoExpress());

        expect(especificacion.esSatisfechaPor(express), isTrue);
        expect(especificacion.esSatisfechaPor(caro), isFalse);
        expect(especificacion.esSatisfechaPor(barato), isFalse);
      });

      test('o compone alternativas', () {
        final especificacion =
            const PedidoMayorA(1000).o(const PedidoExpress());

        expect(especificacion.esSatisfechaPor(express), isTrue);
        expect(especificacion.esSatisfechaPor(caro), isTrue);
        expect(especificacion.esSatisfechaPor(barato), isFalse);
      });

      test('no invierte la condición', () {
        final especificacion = const PedidoMayorA(1000).no();

        expect(especificacion.esSatisfechaPor(barato), isTrue);
        expect(especificacion.esSatisfechaPor(caro), isFalse);
      });
    });

    group('RepositorioConCache', () {
      late RepositorioPedidosEnMemoria interno;
      late RepositorioConCache cache;

      setUp(() {
        interno = RepositorioPedidosEnMemoria();
        cache = RepositorioConCache(interno);
        interno.guardar(const Pedido(id: 'p1', totalCentavos: 1000));
      });

      test('la primera búsqueda consulta el repositorio interno', () {
        final pedido = cache.buscar('p1');

        expect(pedido?.totalCentavos, 1000);
        expect(interno.consultas, 1);
        expect(cache.fallos, 1);
      });

      test('la segunda búsqueda usa la caché', () {
        cache.buscar('p1');
        final pedido = cache.buscar('p1');

        expect(pedido?.totalCentavos, 1000);
        expect(interno.consultas, 1);
        expect(cache.aciertos, 1);
      });

      test('cachea también los resultados ausentes', () {
        cache.buscar('no-existe');
        cache.buscar('no-existe');

        expect(interno.consultas, 1);
      });

      test('guardar invalida la caché del pedido', () {
        cache.buscar('p1');
        cache.guardar(const Pedido(id: 'p1', totalCentavos: 2000));
        final actualizado = cache.buscar('p1');

        expect(actualizado?.totalCentavos, 2000);
        expect(interno.consultas, 2);
      });
    });
  });
}
