// Proyecto 10 - Capstone de arquitectura
//
// Capa de aplicación. Completa los TODO del caso de uso sin depender de
// infraestructura, de `dart:io` ni de `dart:convert`.
//
// Este archivo debe quedar limpio con `dart analyze`.

// Capa de aplicación: puertos que la infraestructura debe implementar.

import 'domain.dart';

abstract interface class Reloj {
  DateTime ahora();
}

abstract interface class Notificador {
  void enviar({required String destino, required String mensaje});
}

abstract interface class RepositorioGastos {
  void guardar(SolicitudGasto solicitud);

  SolicitudGasto? buscar(String id);

  List<SolicitudGasto> listar();

  List<SolicitudGasto> porEmpleado(String empleadoId);
}

/// Almacén de texto: la persistencia JSON no conoce archivos ni red.
abstract interface class Almacen {
  String? leer();

  void escribir(String contenido);
}

// Capa de aplicación: casos de uso sobre puertos, sin detalles de entrada/salida.

class ServicioGastos {
  final RepositorioGastos repositorio;
  final Reloj reloj;
  final Notificador notificador;
  final PoliticaAprobacion politica;

  ServicioGastos({
    required this.repositorio,
    required this.reloj,
    required this.notificador,
    required this.politica,
  });

  SolicitudGasto crear({
    required String empleadoId,
    required String concepto,
    required Categoria categoria,
    required Dinero importe,
  }) {
    // TODO: evalúa la política con el reloj, crea la solicitud con un id
    // nuevo, guárdala y notifica al empleado. Devuelve la solicitud.
    throw UnimplementedError('Implementa crear');
  }

  SolicitudGasto aprobar(String id, {required String aprobador}) {
    // TODO: valida el aprobador, exige una solicitud pendiente, guárdala
    // con Aprobada(fecha del reloj, aprobador) y notifica. Si no existe o
    // no está pendiente, lanza GastoException.
    throw UnimplementedError('Implementa aprobar');
  }

  SolicitudGasto rechazar(String id, {required String motivo}) {
    // TODO: valida el motivo, exige una solicitud pendiente, guárdala con
    // Rechazada(fecha del reloj, motivo) y notifica.
    throw UnimplementedError('Implementa rechazar');
  }

  List<SolicitudGasto> pendientes() {
    // TODO: devuelve solo las solicitudes pendientes del repositorio.
    throw UnimplementedError('Implementa pendientes');
  }

  List<SolicitudGasto> deEmpleado(String empleadoId) {
    // TODO: delega en el repositorio filtrando por empleado.
    throw UnimplementedError('Implementa deEmpleado');
  }

  Dinero totalAprobado() {
    // TODO: suma los importes de las solicitudes aprobadas.
    throw UnimplementedError('Implementa totalAprobado');
  }
}
