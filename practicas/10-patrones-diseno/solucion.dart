import 'package:dart_poo_lab/practicas/solucion_10_patrones_diseno.dart';

void main() {
  final bitacora = BitacoraObservador();
  final pedido = PedidoObservable()..suscribir(bitacora);
  final servicio = PedidoService(
    estrategia: const PrecioConDescuento(20),
    pedido: pedido,
    canal: CanalFactory.crear('email'),
  );

  print(servicio.procesar(100));
  print('Eventos: ${bitacora.eventos}');
  print('Canal sms: ${CanalFactory.crear('sms').enviar('Hola')}');
}
