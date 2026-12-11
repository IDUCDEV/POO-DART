import 'package:dart_poo_lab/proyectos/checkout.dart';
import 'package:test/test.dart';

class RepositorioFake implements RepositorioProductos {
  final Map<String, Producto> _datos;

  RepositorioFake(this._datos);

  @override
  Producto? buscarPorSku(String sku) => _datos[sku];
}

void main() {
  const teclado = Producto(
    sku: 'p1',
    nombre: 'Teclado',
    precio: Dinero(5000, 'EUR'),
  );
  const mouse = Producto(
    sku: 'p2',
    nombre: 'Mouse',
    precio: Dinero(2500, 'EUR'),
  );

  RepositorioFake repositorio() => RepositorioFake(<String, Producto>{
        'p1': teclado,
        'p2': mouse,
      });

  group('Proyecto 02 - Checkout e-commerce', () {
    test('el carrito acumula unidades y calcula el subtotal', () {
      // Arrange
      final carrito = Carrito(repositorio());

      // Act
      carrito.agregar('p1', cantidad: 2);
      carrito.agregar('p2');

      // Assert
      expect(carrito.unidades, equals(3));
      expect(carrito.subtotal(), equals(const Dinero(12500, 'EUR')));
      expect(carrito.lineas, hasLength(2));
    });

    test('quitar y vaciar ajustan el carrito', () {
      // Arrange
      final carrito = Carrito(repositorio())..agregar('p1', cantidad: 3);

      // Act
      carrito.quitar('p1', cantidad: 2);
      final trasQuitar = carrito.unidades;
      carrito.vaciar();

      // Assert
      expect(trasQuitar, equals(1));
      expect(carrito.unidades, equals(0));
    });

    test('rechaza productos inexistentes y cantidades no positivas', () {
      // Arrange
      final carrito = Carrito(repositorio());

      // Act & Assert
      expect(
        () => carrito.agregar('no-existe'),
        throwsA(isA<ProductoNoEncontradoException>()),
      );
      expect(
        () => carrito.agregar('p1', cantidad: 0),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('las políticas de descuento calculan sobre el subtotal', () {
      // Arrange
      const subtotal = Dinero(10000, 'EUR');

      // Act & Assert
      expect(const SinDescuento().aplicar(subtotal),
          equals(const Dinero(0, 'EUR')));
      expect(
        const DescuentoPorcentaje(10).aplicar(subtotal),
        equals(const Dinero(1000, 'EUR')),
      );
      expect(
        const DescuentoFijo(Dinero(15000, 'EUR')).aplicar(subtotal),
        equals(subtotal),
      );
    });

    test('crearPedido aplica descuento y emite PedidoCreado', () async {
      // Arrange
      final servicio = ServicioCheckout(
        repositorio(),
        politica: const DescuentoPorcentaje(10),
      );
      final eventos = <EventoPedido>[];
      final suscripcion = servicio.eventos.listen(eventos.add);
      final carrito = Carrito(repositorio())
        ..agregar('p1', cantidad: 2)
        ..agregar('p2');

      // Act
      final pedido = servicio.crearPedido(carrito);
      await pumpEventQueue();

      // Assert
      expect(pedido.subtotal, equals(const Dinero(12500, 'EUR')));
      expect(pedido.descuento, equals(const Dinero(1250, 'EUR')));
      expect(pedido.total, equals(const Dinero(11250, 'EUR')));
      expect(pedido.estado, equals('creado'));
      expect(eventos.single, isA<PedidoCreado>());
      await suscripcion.cancel();
      await servicio.cerrar();
    });

    test('pagar y enviar respetan el ciclo de vida y emiten eventos', () async {
      // Arrange
      final servicio = ServicioCheckout(repositorio());
      final eventos = <EventoPedido>[];
      final suscripcion = servicio.eventos.listen(eventos.add);
      final carrito = Carrito(repositorio())..agregar('p1');
      final pedido = servicio.crearPedido(carrito);

      // Act
      servicio.pagar(pedido);
      servicio.enviar(pedido, 'Calle 1');
      await pumpEventQueue();

      // Assert
      expect(pedido.estado, equals('enviado'));
      expect(eventos, hasLength(3));
      expect(eventos[1], isA<PedidoPagado>());
      expect(eventos[2], isA<PedidoEnviado>());
      await suscripcion.cancel();
      await servicio.cerrar();
    });

    test('rechaza transiciones de estado inválidas y carrito vacío', () {
      // Arrange
      final servicio = ServicioCheckout(repositorio());
      final carrito = Carrito(repositorio())..agregar('p1');
      final pedido = servicio.crearPedido(carrito);

      // Act & Assert
      expect(
        () => servicio.enviar(pedido, 'Calle 1'),
        throwsA(isA<EstadoPedidoInvalidoException>()),
      );
      expect(
        () => servicio.crearPedido(Carrito(repositorio())),
        throwsA(isA<CarritoVacioException>()),
      );
    });

    test('los eventos hacen round-trip JSON polimórfico', () {
      // Arrange
      const eventos = <EventoPedido>[
        PedidoCreado(
            pedidoId: 'PED-1', unidades: 2, total: Dinero(1000, 'EUR')),
        PedidoPagado(pedidoId: 'PED-1', total: Dinero(1000, 'EUR')),
        PedidoEnviado(pedidoId: 'PED-1', direccion: 'Calle 1'),
      ];

      // Act & Assert
      for (final evento in eventos) {
        final recuperado = EventoPedido.fromJson(evento.toJson());
        expect(recuperado.runtimeType, equals(evento.runtimeType));
        expect(recuperado.pedidoId, equals(evento.pedidoId));
        expect(recuperado.toJson(), equals(evento.toJson()));
      }
    });

    test('rechaza eventos JSON inválidos', () {
      // Act & Assert
      expect(
        () => EventoPedido.fromJson(<String, Object?>{'tipo': 'desconocido'}),
        throwsA(isA<FormatException>()),
      );
      expect(
        () => EventoPedido.fromJson(<String, Object?>{
          'tipo': 'pagado',
          'pedidoId': 'PED-1',
          'total': -1,
          'moneda': 'EUR',
        }),
        throwsA(isA<FormatException>()),
      );
    });
  });
}
