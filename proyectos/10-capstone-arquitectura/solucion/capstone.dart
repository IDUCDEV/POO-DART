import 'package:dart_poo_lab/proyectos/capstone_arquitectura.dart';

void main() {
  final reloj = RelojFijo(DateTime.utc(2026, 3, 1, 9));
  final almacen = AlmacenEnMemoria();
  final composicion = ComposicionGastos.persistente(
    almacen: almacen,
    reloj: reloj,
  );
  final servicio = composicion.servicio;

  final comida = servicio.crear(
    empleadoId: 'ana',
    concepto: 'Comida con cliente',
    categoria: Categoria.comida,
    importe: Dinero.desde(45),
  );
  print('Creada: $comida');

  final vuelo = servicio.crear(
    empleadoId: 'luis',
    concepto: 'Vuelo a Madrid',
    categoria: Categoria.viaje,
    importe: Dinero.desde(320),
  );
  print('Pendiente: $vuelo');

  final hotel = servicio.crear(
    empleadoId: 'eva',
    concepto: 'Hotel',
    categoria: Categoria.viaje,
    importe: Dinero.desde(200),
  );
  servicio.rechazar(hotel.id, motivo: 'Fuera de presupuesto');
  print('Rechazada: ${servicio.pendientes().length} pendientes');

  final aprobada = servicio.aprobar(vuelo.id, aprobador: 'Ana');
  print('Aprobada: $aprobada');
  print('Pendientes: ${servicio.pendientes().map((s) => s.id).toList()}');
  print('Total aprobado: ${servicio.totalAprobado()}');
  print('Gastos de Luis: ${servicio.deEmpleado('luis').length}');

  final recuperada = ComposicionGastos.persistente(
    almacen: almacen,
    reloj: reloj,
  );
  print('Tras recargar JSON: ${recuperada.repositorio.listar().length} gastos');
  print('Total aprobado persistido: ${recuperada.servicio.totalAprobado()}');

  final notificador = composicion.notificador as NotificadorEnMemoria;
  print('Notificaciones:');
  for (final mensaje in notificador.mensajes) {
    print('  $mensaje');
  }

  print('Composición de producción disponible con ruta de archivo: '
      'ComposicionGastos.produccion(ruta: ...)');
  print('Reloj de la composición: ${composicion.reloj.runtimeType}');
}
