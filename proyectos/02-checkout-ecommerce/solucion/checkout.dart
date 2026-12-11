import 'package:dart_poo_lab/proyectos/checkout.dart';

class RepositorioEnMemoria implements RepositorioProductos {
  final Map<String, Producto> _datos;

  RepositorioEnMemoria(this._datos);

  @override
  Producto? buscarPorSku(String sku) => _datos[sku];
}

Future<void> main() async {
  final repositorio = RepositorioEnMemoria(<String, Producto>{
    'p1': const Producto(
      sku: 'p1',
      nombre: 'Teclado',
      precio: Dinero(5000, 'EUR'),
    ),
    'p2': const Producto(
      sku: 'p2',
      nombre: 'Mouse',
      precio: Dinero(2500, 'EUR'),
    ),
  });

  final servicio = ServicioCheckout(
    repositorio,
    politica: const DescuentoPorcentaje(10),
  );
  servicio.eventos.listen((evento) => print('Evento: ${evento.toJson()}'));

  final carrito = Carrito(repositorio)
    ..agregar('p1', cantidad: 2)
    ..agregar('p2');

  final pedido = servicio.crearPedido(carrito);
  print('Subtotal: ${pedido.subtotal}');
  print('Descuento: ${pedido.descuento}');
  print('Total: ${pedido.total}');

  servicio.pagar(pedido);
  servicio.enviar(pedido, 'Calle Mayor 1');
  print('Estado final: ${pedido.estado}');

  await Future<void>.delayed(Duration.zero);
  await servicio.cerrar();
}
