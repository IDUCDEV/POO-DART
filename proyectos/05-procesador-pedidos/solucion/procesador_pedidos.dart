import 'package:dart_poo_lab/proyectos/procesador_pedidos.dart';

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

Future<void> main() async {
  const procesador = ProcesadorPedidos(capacidadCola: 2);

  final pedidos = <Pedido>[
    pedido(
        'P1', <(String, int, int)>[('teclado', 2, 5000), ('mouse', 1, 2500)]),
    pedido('P2', <(String, int, int)>[('monitor', 1, 20000)]),
    pedido('P3', <(String, int, int)>[('mouse', 3, 2500)]),
  ];

  print('Procesando ${pedidos.length} pedidos con cola de capacidad '
      '${procesador.capacidadCola}...');
  final reporte = await procesador.procesar(pedidos);

  print(reporte);
  print('Unidades por SKU: ${reporte.unidadesPorSku}');
  print('JSON: ${reporte.toJson()}');
}
