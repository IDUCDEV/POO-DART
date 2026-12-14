import 'package:dart_poo_lab/practicas/solucion_25_patrones_estructurales.dart';

void main() {
  const caro = Pedido(id: 'p1', totalCentavos: 5000, express: true);
  const barato = Pedido(id: 'p2', totalCentavos: 500);

  final especificacion = const PedidoMayorA(1000).y(const PedidoExpress());
  print('caro cumple: ${especificacion.esSatisfechaPor(caro)}');
  print('barato cumple: ${especificacion.esSatisfechaPor(barato)}');
  print('barato no cumple: ${especificacion.no().esSatisfechaPor(barato)}');

  final interno = RepositorioPedidosEnMemoria();
  final cache = RepositorioConCache(interno);
  interno.guardar(caro);

  print('primera búsqueda: ${cache.buscar('p1')?.id}');
  print('segunda búsqueda: ${cache.buscar('p1')?.id}');
  print('consultas al interno: ${interno.consultas}');

  cache.guardar(const Pedido(id: 'p1', totalCentavos: 7000));
  print('tras guardar: ${cache.buscar('p1')?.totalCentavos} centavos');
  print('aciertos: ${cache.aciertos}, fallos: ${cache.fallos}');
}
