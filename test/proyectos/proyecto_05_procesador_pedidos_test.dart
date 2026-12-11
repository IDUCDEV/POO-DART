import 'package:dart_poo_lab/proyectos/procesador_pedidos.dart';
import 'package:test/test.dart';

Pedido pedido(String id, List<(String, int, int)> lineas) => Pedido(
      id: id,
      lineas: lineas
          .map(
            (linea) => LineaPedido(
              sku: linea.$1,
              cantidad: linea.$2,
              precioUnitario: Dinero(linea.$3, 'EUR'),
            ),
          )
          .toList(),
    );

void main() {
  group('Proyecto 05 - Procesador de pedidos concurrente', () {
    test('LineaPedido calcula su subtotal y Pedido suma unidades', () {
      // Arrange
      final linea = LineaPedido(
        sku: 'p1',
        cantidad: 3,
        precioUnitario: const Dinero(1000, 'EUR'),
      );
      final actual = pedido('P1', <(String, int, int)>[
        ('p1', 3, 1000),
        ('p2', 2, 2500),
      ]);

      // Act & Assert
      expect(linea.subtotalCentavos, equals(3000));
      expect(actual.unidades, equals(5));
    });

    test('Pedido rechaza líneas vacías y cantidades no positivas', () {
      // Act & Assert
      expect(
        () => Pedido(id: 'P1', lineas: const <LineaPedido>[]),
        throwsA(isA<ArgumentError>()),
      );
      expect(
        () => LineaPedido(
          sku: 'p1',
          cantidad: 0,
          precioUnitario: const Dinero(100, 'EUR'),
        ),
        throwsA(isA<ArgumentError>()),
      );
      expect(
        () => LineaPedido(
          sku: '  ',
          cantidad: 1,
          precioUnitario: const Dinero(100, 'EUR'),
        ),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('totalCentavos multiplica precios por cantidades', () {
      // Act
      final total = totalCentavos(
        <int>[1000, 2500, 500],
        <int>[2, 1, 4],
      );

      // Assert
      expect(total, equals(6500));
    });

    test('ColaConBackpressure respeta FIFO y bloquea cuando está llena',
        () async {
      // Arrange
      final cola = ColaConBackpressure<int>(1);
      await cola.agregar(1);
      var liberado = false;

      // Act
      final segundo = cola.agregar(2).then((_) => liberado = true);
      await pumpEventQueue();
      final bloqueado = !liberado;
      final primero = await cola.tomar();
      await segundo;
      final segundoValor = await cola.tomar();
      cola.cerrar();
      final fin = await cola.tomar();

      // Assert
      expect(bloqueado, isTrue);
      expect(primero, equals(1));
      expect(liberado, isTrue);
      expect(segundoValor, equals(2));
      expect(fin, isNull);
    });

    test('cerrar vacía los elementos pendientes y despierta al consumidor',
        () async {
      // Arrange
      final cola = ColaConBackpressure<String>(2);
      final esperando = cola.tomar();

      // Act
      cola.cerrar();
      final resultado = await esperando;

      // Assert
      expect(resultado, isNull);
      expect(cola.cerrada, isTrue);
      expect(() => cola.agregar('x'), throwsA(isA<StateError>()));
    });

    test('procesar agrega totales y unidades por SKU', () async {
      // Arrange
      const procesador = ProcesadorPedidos(capacidadCola: 2);
      final pedidos = <Pedido>[
        pedido('P1', <(String, int, int)>[('p1', 2, 1000), ('p2', 1, 2500)]),
        pedido('P2', <(String, int, int)>[('p1', 1, 1000), ('p2', 3, 2500)]),
      ];

      // Act
      final reporte = await procesador.procesar(pedidos);

      // Assert
      expect(reporte.pedidos, equals(2));
      expect(reporte.unidades, equals(7));
      expect(reporte.total, equals(const Dinero(13000, 'EUR')));
      expect(reporte.unidadesPorSku, equals(<String, int>{'p1': 3, 'p2': 4}));
    });

    test('procesar con capacidad 1 mantiene el orden y el resultado', () async {
      // Arrange
      const procesador = ProcesadorPedidos(capacidadCola: 1);
      final pedidos = List<Pedido>.generate(
        4,
        (indice) => pedido(
          'P$indice',
          <(String, int, int)>[('p1', 1, 100 * (indice + 1))],
        ),
      );

      // Act
      final reporte = await procesador.procesar(pedidos);

      // Assert
      expect(reporte.pedidos, equals(4));
      expect(reporte.unidades, equals(4));
      expect(reporte.total, equals(const Dinero(1000, 'EUR')));
    });

    test('procesar una lista vacía devuelve un reporte vacío', () async {
      // Arrange
      const procesador = ProcesadorPedidos();

      // Act
      final reporte = await procesador.procesar(const <Pedido>[]);

      // Assert
      expect(reporte.pedidos, equals(0));
      expect(reporte.unidades, equals(0));
      expect(reporte.total, equals(const Dinero(0, 'EUR')));
      expect(reporte.unidadesPorSku, isEmpty);
    });

    test('Reporte serializa sus campos a JSON', () async {
      // Arrange
      const procesador = ProcesadorPedidos();
      final pedidos = <Pedido>[
        pedido('P1', <(String, int, int)>[('p1', 2, 1500)]),
      ];

      // Act
      final reporte = await procesador.procesar(pedidos);
      final json = reporte.toJson();

      // Assert
      expect(json['pedidos'], equals(1));
      expect(json['unidades'], equals(2));
      expect(json['total'], equals(3000));
      expect(json['moneda'], equals('EUR'));
      expect(json['unidadesPorSku'], equals(<String, int>{'p1': 2}));
    });
  });
}
