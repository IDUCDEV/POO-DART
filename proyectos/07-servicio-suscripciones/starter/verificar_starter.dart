import 'dart:io';

import 'suscripciones.dart' as entrega;

void main() {
  final fallos = <String>[];

  void comprobar(String nombre, bool Function() prueba) {
    try {
      if (!prueba()) {
        fallos.add(nombre);
      }
    } catch (error) {
      fallos.add('$nombre -> $error');
    }
  }

  final plan = entrega.Plan(
    id: 'pro',
    nombre: 'Plan Pro',
    precioMensual: const entrega.Dinero(999, 'EUR'),
  );
  final inicio = DateTime.utc(2026, 1, 1);

  entrega.ServicioSuscripciones servicio({
    entrega.RelojFijo? reloj,
    entrega.PasarelaEnMemoria? pasarela,
    entrega.RepositorioSuscripcionesEnMemoria? repositorio,
    entrega.NotificadorEnMemoria? notificador,
  }) =>
      entrega.ServicioSuscripciones(
        reloj: reloj ?? entrega.RelojFijo(inicio),
        pasarela: pasarela ?? entrega.PasarelaEnMemoria(),
        repositorio: repositorio ?? entrega.RepositorioSuscripcionesEnMemoria(),
        notificador: notificador ?? entrega.NotificadorEnMemoria(),
      );

  comprobar('usa el reloj inyectado en el alta', () {
    final reloj = entrega.RelojFijo(inicio);
    final suscripcion = servicio(reloj: reloj).alta(
      clienteId: 'c1',
      plan: plan,
    );
    return suscripcion.inicio == inicio &&
        suscripcion.fin == DateTime.utc(2026, 1, 31);
  });

  comprobar('guarda en el repositorio inyectado', () {
    final repositorio = entrega.RepositorioSuscripcionesEnMemoria();
    final suscripcion = servicio(repositorio: repositorio).alta(
      clienteId: 'c1',
      plan: plan,
    );
    return identical(repositorio.buscar(suscripcion.id), suscripcion);
  });

  comprobar('notifica el alta', () {
    final notificador = entrega.NotificadorEnMemoria();
    servicio(notificador: notificador).alta(clienteId: 'c1', plan: plan);
    return notificador.mensajes.length == 1 &&
        notificador.mensajes.single.destino == 'c1';
  });

  comprobar('cobra el precio del plan', () {
    final pasarela = entrega.PasarelaEnMemoria();
    servicio(pasarela: pasarela).alta(clienteId: 'c1', plan: plan);
    return pasarela.cobros.length == 1 &&
        pasarela.cobros.single.importe == plan.precioMensual;
  });

  comprobar('un pago rechazado no guarda ni notifica', () {
    final repositorio = entrega.RepositorioSuscripcionesEnMemoria();
    final notificador = entrega.NotificadorEnMemoria();
    final conRechazo = servicio(
      pasarela: entrega.PasarelaEnMemoria(aprobada: false),
      repositorio: repositorio,
      notificador: notificador,
    );
    try {
      conRechazo.alta(clienteId: 'c1', plan: plan);
      return false;
    } on entrega.PagoRechazadoException {
      return repositorio.listar().isEmpty && notificador.mensajes.isEmpty;
    }
  });

  comprobar('renovar extiende y cobra', () {
    final pasarela = entrega.PasarelaEnMemoria();
    final servicioActual = servicio(pasarela: pasarela);
    final suscripcion = servicioActual.alta(clienteId: 'c1', plan: plan);
    final renovada = servicioActual.renovar(suscripcion.id);
    return pasarela.cobros.length == 2 &&
        renovada.fin == DateTime.utc(2026, 3, 2);
  });

  comprobar('cancelar cambia el estado', () {
    final servicioActual = servicio();
    final suscripcion = servicioActual.alta(clienteId: 'c1', plan: plan);
    servicioActual.cancelar(suscripcion.id);
    try {
      servicioActual.cancelar(suscripcion.id);
      return false;
    } on entrega.TransicionInvalidaException {
      return suscripcion.cancelada;
    }
  });

  comprobar('vencidas usa el reloj inyectado', () {
    final reloj = entrega.RelojFijo(inicio);
    final servicioActual = servicio(reloj: reloj);
    final suscripcion = servicioActual.alta(clienteId: 'c1', plan: plan);
    reloj.avanzar(const Duration(days: 31));
    final vencidas = servicioActual.vencidas();
    return vencidas.length == 1 &&
        vencidas.single.id == suscripcion.id &&
        suscripcion.estado == entrega.EstadoSuscripcion.vencida;
  });

  comprobar('el contenedor de pruebas cablea adaptadores', () {
    final contenedor = entrega.ContenedorSuscripciones.pruebas(
      reloj: entrega.RelojFijo(inicio),
    );
    final suscripcion = contenedor.servicio.alta(
      clienteId: 'c1',
      plan: plan,
    );
    return contenedor.repositorio.buscar(suscripcion.id) != null &&
        contenedor.notificador is entrega.NotificadorEnMemoria;
  });

  comprobar('el contenedor de producción cablea el servicio completo', () {
    final contenedor = entrega.ContenedorSuscripciones.produccion();
    final suscripcion = contenedor.servicio.alta(clienteId: 'c1', plan: plan);
    return contenedor.reloj is entrega.RelojSistema &&
        contenedor.repositorio.buscar(suscripcion.id) != null;
  });

  if (fallos.isEmpty) {
    print('OK: proyecto 07 completo.');
    return;
  }

  print('FALLOS en el starter del proyecto 07:');
  for (final fallo in fallos) {
    print('- $fallo');
  }
  exitCode = 1;
}
