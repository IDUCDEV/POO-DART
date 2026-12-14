import 'dart:io';

import 'application.dart' as app;
import 'domain.dart' as dominio;
import 'infrastructure.dart' as infra;

void main() {
  final fallos = <String>[];
  final ahora = DateTime.utc(2026, 3, 1, 10);

  void comprobar(String nombre, bool Function() prueba) {
    try {
      if (!prueba()) {
        fallos.add(nombre);
      }
    } catch (error) {
      fallos.add('$nombre -> $error');
    }
  }

  dominio.Dinero eur(int centavos) => dominio.Dinero(centavos, 'EUR');

  app.ServicioGastos servicio({
    app.RepositorioGastos? repositorio,
    app.Notificador? notificador,
    dominio.Dinero? limite,
  }) =>
      app.ServicioGastos(
        repositorio: repositorio ?? infra.RepositorioGastosEnMemoria(),
        reloj: infra.RelojFijo(ahora),
        notificador: notificador ?? infra.NotificadorEnMemoria(),
        politica: dominio.UmbralAprobacion(limite ?? eur(10000)),
      );

  dominio.SolicitudGasto solicitud({
    String id = 'G-001',
    String empleadoId = 'e1',
    dominio.Dinero? importe,
    dominio.EstadoSolicitud estado = const dominio.Pendiente(),
  }) =>
      dominio.SolicitudGasto(
        id: id,
        empleadoId: empleadoId,
        concepto: 'Vuelo',
        categoria: dominio.Categoria.viaje,
        importe: importe ?? eur(12000),
        creadaEn: ahora,
        estado: estado,
      );

  comprobar('el dominio valida los datos de la solicitud', () {
    try {
      solicitud(importe: eur(0));
      return false;
    } on dominio.GastoException {
      return true;
    }
  });

  comprobar('la política aprueba hasta el umbral', () {
    final politica = dominio.UmbralAprobacion(eur(10000));
    return politica.evaluar(importe: eur(10000), ahora: ahora)
            is dominio.Aprobada &&
        politica.evaluar(importe: eur(10001), ahora: ahora)
            is dominio.Pendiente;
  });

  comprobar('crear aprueba automáticamente y notifica', () {
    final notificador = infra.NotificadorEnMemoria();
    final repositorio = infra.RepositorioGastosEnMemoria();
    final creada = servicio(
      repositorio: repositorio,
      notificador: notificador,
    ).crear(
      empleadoId: 'e1',
      concepto: 'Comida',
      categoria: dominio.Categoria.comida,
      importe: eur(5000),
    );
    return creada.estaAprobada &&
        creada.id == 'G-001' &&
        repositorio.buscar(creada.id) != null &&
        notificador.mensajes.length == 1;
  });

  comprobar('crear deja pendiente un gasto grande', () {
    final creada = servicio().crear(
      empleadoId: 'e1',
      concepto: 'Vuelo',
      categoria: dominio.Categoria.viaje,
      importe: eur(50000),
    );
    return creada.estaPendiente;
  });

  comprobar('aprobar registra fecha, aprobador y notifica', () {
    final notificador = infra.NotificadorEnMemoria();
    final actual = servicio(notificador: notificador);
    final creada = actual.crear(
      empleadoId: 'e1',
      concepto: 'Vuelo',
      categoria: dominio.Categoria.viaje,
      importe: eur(50000),
    );
    final aprobada = actual.aprobar(creada.id, aprobador: 'Ana');
    final estado = aprobada.estado;
    return aprobada.estaAprobada &&
        estado is dominio.Aprobada &&
        estado.fecha == ahora &&
        estado.aprobadaPor == 'Ana' &&
        notificador.mensajes.length == 2;
  });

  comprobar('rechazar conserva el motivo', () {
    final actual = servicio();
    final creada = actual.crear(
      empleadoId: 'e1',
      concepto: 'Vuelo',
      categoria: dominio.Categoria.viaje,
      importe: eur(50000),
    );
    final rechazada = actual.rechazar(creada.id, motivo: 'Sin presupuesto');
    final estado = rechazada.estado;
    return rechazada.estaRechazada &&
        estado is dominio.Rechazada &&
        estado.motivo == 'Sin presupuesto';
  });

  comprobar('no se aprueba dos veces', () {
    final actual = servicio();
    final creada = actual.crear(
      empleadoId: 'e1',
      concepto: 'Vuelo',
      categoria: dominio.Categoria.viaje,
      importe: eur(50000),
    );
    actual.aprobar(creada.id, aprobador: 'Ana');
    try {
      actual.aprobar(creada.id, aprobador: 'Ana');
      return false;
    } on dominio.GastoException {
      return true;
    }
  });

  comprobar('pendientes y totalAprobado reflejan el repositorio', () {
    final actual = servicio();
    actual.crear(
      empleadoId: 'e1',
      concepto: 'Comida',
      categoria: dominio.Categoria.comida,
      importe: eur(5000),
    );
    actual.crear(
      empleadoId: 'e2',
      concepto: 'Vuelo',
      categoria: dominio.Categoria.viaje,
      importe: eur(50000),
    );
    return actual.pendientes().length == 1 &&
        actual.deEmpleado('e1').length == 1 &&
        actual.totalAprobado() == eur(5000);
  });

  comprobar('el repositorio JSON persiste y recupera', () {
    final almacen = infra.AlmacenEnMemoria();
    final primero = infra.RepositorioGastosJson(almacen);
    primero.guardar(solicitud());
    primero.guardar(
      solicitud(
        id: 'G-002',
        estado: dominio.Aprobada(fecha: ahora, aprobadaPor: 'Ana'),
      ),
    );
    final segundo = infra.RepositorioGastosJson(almacen);
    final recuperada = segundo.buscar('G-001');
    return segundo.listar().length == 2 &&
        recuperada != null &&
        recuperada.importe == eur(12000) &&
        segundo.buscar('G-002')?.estaAprobada == true;
  });

  comprobar('un almacén corrupto falla con FormatException', () {
    try {
      infra.RepositorioGastosJson(infra.AlmacenEnMemoria('no es json'));
      return false;
    } on FormatException {
      return true;
    }
  });

  comprobar('el composition root en memoria cablea el servicio', () {
    final composicion = infra.ComposicionGastos.enMemoria(
      reloj: infra.RelojFijo(ahora),
    );
    final creada = composicion.servicio.crear(
      empleadoId: 'e1',
      concepto: 'Comida',
      categoria: dominio.Categoria.comida,
      importe: eur(5000),
    );
    return composicion.repositorio.buscar(creada.id) != null &&
        composicion.notificador is infra.NotificadorEnMemoria;
  });

  comprobar('el composition root persistente recupera el estado', () {
    final almacen = infra.AlmacenEnMemoria();
    final primero = infra.ComposicionGastos.persistente(
      almacen: almacen,
      reloj: infra.RelojFijo(ahora),
    );
    final creada = primero.servicio.crear(
      empleadoId: 'e1',
      concepto: 'Vuelo',
      categoria: dominio.Categoria.viaje,
      importe: eur(50000),
    );
    final segundo = infra.ComposicionGastos.persistente(
      almacen: almacen,
      reloj: infra.RelojFijo(ahora),
    );
    return segundo.repositorio.buscar(creada.id)?.estaPendiente == true;
  });

  if (fallos.isEmpty) {
    print('OK: proyecto 10 completo.');
    return;
  }

  print('FALLOS en el starter del proyecto 10:');
  for (final fallo in fallos) {
    print('- $fallo');
  }
  exitCode = 1;
}
