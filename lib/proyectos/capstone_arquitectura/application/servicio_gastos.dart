// Capa de aplicación: casos de uso sobre puertos, sin detalles de entrada/salida.

import '../domain/dinero.dart';
import '../domain/politica_aprobacion.dart';
import '../domain/solicitud_gasto.dart';
import 'ports.dart';

class ServicioGastos {
  final RepositorioGastos repositorio;
  final Reloj reloj;
  final Notificador notificador;
  final PoliticaAprobacion politica;
  int _secuencia;

  ServicioGastos({
    required this.repositorio,
    required this.reloj,
    required this.notificador,
    required this.politica,
  }) : _secuencia = _mayorSecuencia(repositorio.listar());

  SolicitudGasto crear({
    required String empleadoId,
    required String concepto,
    required Categoria categoria,
    required Dinero importe,
  }) {
    final ahora = reloj.ahora();
    final estado = politica.evaluar(importe: importe, ahora: ahora);
    final solicitud = SolicitudGasto(
      id: _nuevoId(),
      empleadoId: empleadoId,
      concepto: concepto,
      categoria: categoria,
      importe: importe,
      creadaEn: ahora,
      estado: estado,
    );
    repositorio.guardar(solicitud);
    final mensaje = switch (estado) {
      Aprobada() => 'Solicitud ${solicitud.id} aprobada automáticamente',
      Pendiente() => 'Solicitud ${solicitud.id} pendiente de aprobación',
      Rechazada() => 'Solicitud ${solicitud.id} rechazada',
    };
    notificador.enviar(destino: empleadoId, mensaje: mensaje);
    return solicitud;
  }

  SolicitudGasto aprobar(String id, {required String aprobador}) {
    if (aprobador.trim().isEmpty) {
      throw const GastoException('El aprobador es obligatorio');
    }
    final solicitud = _obtener(id);
    if (!solicitud.estaPendiente) {
      throw GastoException(
        'Solo se aprueban solicitudes pendientes: ${solicitud.id}',
      );
    }
    final aprobada = solicitud.conEstado(
      Aprobada(fecha: reloj.ahora(), aprobadaPor: aprobador),
    );
    repositorio.guardar(aprobada);
    notificador.enviar(
      destino: aprobada.empleadoId,
      mensaje: 'Solicitud ${aprobada.id} aprobada por $aprobador',
    );
    return aprobada;
  }

  SolicitudGasto rechazar(String id, {required String motivo}) {
    if (motivo.trim().isEmpty) {
      throw const GastoException('El motivo es obligatorio');
    }
    final solicitud = _obtener(id);
    if (!solicitud.estaPendiente) {
      throw GastoException(
        'Solo se rechazan solicitudes pendientes: ${solicitud.id}',
      );
    }
    final rechazada = solicitud.conEstado(
      Rechazada(fecha: reloj.ahora(), motivo: motivo),
    );
    repositorio.guardar(rechazada);
    notificador.enviar(
      destino: rechazada.empleadoId,
      mensaje: 'Solicitud ${rechazada.id} rechazada: $motivo',
    );
    return rechazada;
  }

  List<SolicitudGasto> pendientes() => repositorio
      .listar()
      .where((solicitud) => solicitud.estaPendiente)
      .toList(growable: false);

  List<SolicitudGasto> deEmpleado(String empleadoId) =>
      repositorio.porEmpleado(empleadoId);

  Dinero totalAprobado() {
    var total = 0;
    var moneda = 'EUR';
    for (final solicitud in repositorio.listar()) {
      if (solicitud.estaAprobada) {
        total += solicitud.importe.centavos;
        moneda = solicitud.importe.moneda;
      }
    }
    return Dinero(total, moneda);
  }

  SolicitudGasto _obtener(String id) {
    final solicitud = repositorio.buscar(id);
    if (solicitud == null) {
      throw GastoException('Solicitud no encontrada: $id');
    }
    return solicitud;
  }

  String _nuevoId() {
    _secuencia++;
    return 'G-${_secuencia.toString().padLeft(3, '0')}';
  }

  static int _mayorSecuencia(List<SolicitudGasto> solicitudes) {
    final patron = RegExp(r'^G-(\d+)$');
    var mayor = 0;
    for (final solicitud in solicitudes) {
      final coincidencia = patron.firstMatch(solicitud.id);
      final numero = coincidencia == null
          ? null
          : int.tryParse(coincidencia.group(1) ?? '');
      if (numero != null && numero > mayor) {
        mayor = numero;
      }
    }
    return mayor;
  }
}
