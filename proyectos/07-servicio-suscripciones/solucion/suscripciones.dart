import 'package:dart_poo_lab/proyectos/suscripciones.dart';

void main() {
  final reloj = RelojFijo(DateTime.utc(2026, 1, 1, 9));
  final contenedor = ContenedorSuscripciones.pruebas(reloj: reloj);
  final plan = Plan(
    id: 'pro',
    nombre: 'Plan Pro',
    precioMensual: Dinero.desde(9.99),
  );

  final primera = contenedor.servicio.alta(clienteId: 'ana', plan: plan);
  print('Alta: ${primera.id} activa hasta ${primera.fin}');

  reloj.avanzar(const Duration(days: 10));
  final renovada = contenedor.servicio.renovar(primera.id);
  print('Renovada hasta ${renovada.fin}');
  print(
    'Cobros registrados: '
    '${(contenedor.pasarela as PasarelaEnMemoria).cobros.length}',
  );

  final segunda = contenedor.servicio.alta(clienteId: 'luis', plan: plan);
  contenedor.servicio.cancelar(segunda.id);
  print('Cancelada: ${segunda.id} (${segunda.estado.name})');

  reloj.avanzar(const Duration(days: 60));
  print(
      'Vencidas: ${contenedor.servicio.vencidas().map((s) => s.id).toList()}');

  final caida = ContenedorSuscripciones.pruebas(
    reloj: RelojFijo(DateTime.utc(2026, 1, 1)),
    pagoAprobado: false,
  );
  try {
    caida.servicio.alta(clienteId: 'eva', plan: plan);
  } on PagoRechazadoException catch (error) {
    print('Pasarela caída sin tocar el servicio: $error');
  }

  print('Notificaciones:');
  for (final mensaje
      in (contenedor.notificador as NotificadorEnMemoria).mensajes) {
    print('  $mensaje');
  }
}
