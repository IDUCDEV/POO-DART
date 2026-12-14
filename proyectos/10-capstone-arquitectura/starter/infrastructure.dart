// Proyecto 10 - Capstone de arquitectura
//
// Capa de infraestructura y composition root. Completa los TODO de JSON y
// del cableado. Los adaptadores en memoria se entregan resueltos. Añade
// `dart:convert` cuando implementes la serialización.
//
// Este archivo debe quedar limpio con `dart analyze`.

import 'dart:io';

import 'application.dart';
import 'domain.dart';

class RelojSistema implements Reloj {
  const RelojSistema();

  @override
  DateTime ahora() => DateTime.now();
}

class RelojFijo implements Reloj {
  DateTime _momento;

  RelojFijo(this._momento);

  @override
  DateTime ahora() => _momento;

  void avanzar(Duration duracion) => _momento = _momento.add(duracion);
}

class Mensaje {
  final String destino;
  final String mensaje;

  const Mensaje({required this.destino, required this.mensaje});

  @override
  String toString() => '[$destino] $mensaje';
}

class NotificadorEnMemoria implements Notificador {
  final List<Mensaje> mensajes = <Mensaje>[];

  @override
  void enviar({required String destino, required String mensaje}) =>
      mensajes.add(Mensaje(destino: destino, mensaje: mensaje));
}

class NotificadorConsola implements Notificador {
  const NotificadorConsola();

  @override
  void enviar({required String destino, required String mensaje}) =>
      print('[notifica $destino] $mensaje');
}

class RepositorioGastosEnMemoria implements RepositorioGastos {
  final Map<String, SolicitudGasto> _solicitudes = <String, SolicitudGasto>{};

  @override
  void guardar(SolicitudGasto solicitud) =>
      _solicitudes[solicitud.id] = solicitud;

  @override
  SolicitudGasto? buscar(String id) => _solicitudes[id];

  @override
  List<SolicitudGasto> listar() => _solicitudes.values.toList(growable: false);

  @override
  List<SolicitudGasto> porEmpleado(String empleadoId) => _solicitudes.values
      .where((solicitud) => solicitud.empleadoId == empleadoId)
      .toList(growable: false);
}

class AlmacenEnMemoria implements Almacen {
  String? _contenido;

  AlmacenEnMemoria([this._contenido]);

  String? get contenido => _contenido;

  @override
  String? leer() => _contenido;

  @override
  void escribir(String contenido) => _contenido = contenido;
}

class AlmacenArchivo implements Almacen {
  final String ruta;

  const AlmacenArchivo(this.ruta);

  @override
  String? leer() {
    final archivo = File(ruta);
    return archivo.existsSync() ? archivo.readAsStringSync() : null;
  }

  @override
  void escribir(String contenido) {
    final archivo = File(ruta);
    archivo.parent.createSync(recursive: true);
    archivo.writeAsStringSync(contenido);
  }
}

/// Traduce entre el dominio y JSON. Vive en infraestructura para que el
/// dominio no dependa de `dart:convert` ni del formato de persistencia.
class SolicitudGastoJson {
  const SolicitudGastoJson._();

  static Map<String, Object?> aJson(SolicitudGasto solicitud) {
    // TODO: serializa id, empleado, concepto, categoría, importe, moneda,
    // fecha de creación y estado. Cada estado necesita su propio `tipo`.
    throw UnimplementedError('Implementa aJson');
  }

  static SolicitudGasto desdeJson(Map<String, Object?> json) {
    // TODO: valida los campos con FormatException y reconstruye la
    // solicitud, incluido el estado sellado y su fecha.
    throw UnimplementedError('Implementa desdeJson');
  }
}

class RepositorioGastosJson implements RepositorioGastos {
  final Almacen almacen;
  final Map<String, SolicitudGasto> _porId = <String, SolicitudGasto>{};

  RepositorioGastosJson(this.almacen) {
    _cargar();
  }

  @override
  void guardar(SolicitudGasto solicitud) {
    _porId[solicitud.id] = solicitud;
    _persistir();
  }

  @override
  SolicitudGasto? buscar(String id) => _porId[id];

  @override
  List<SolicitudGasto> listar() => _porId.values.toList(growable: false);

  @override
  List<SolicitudGasto> porEmpleado(String empleadoId) => _porId.values
      .where((solicitud) => solicitud.empleadoId == empleadoId)
      .toList(growable: false);

  void _cargar() {
    // TODO: lee el almacén, decodifica la lista JSON y reconstruye cada
    // solicitud con SolicitudGastoJson.desdeJson. Un contenido corrupto
    // debe lanzar FormatException.
    throw UnimplementedError('Implementa la carga JSON');
  }

  void _persistir() {
    // TODO: serializa todas las solicitudes y escribe la lista JSON en el
    // almacén.
    throw UnimplementedError('Implementa la persistencia JSON');
  }
}

// Composition root del capstone: el único lugar que conoce las tres capas.

class ComposicionGastos {
  final Reloj reloj;
  final RepositorioGastos repositorio;
  final Notificador notificador;
  final ServicioGastos servicio;

  ComposicionGastos({
    required this.reloj,
    required this.repositorio,
    required this.notificador,
    PoliticaAprobacion? politica,
  }) : servicio = ServicioGastos(
          repositorio: repositorio,
          reloj: reloj,
          notificador: notificador,
          politica: politica ?? const UmbralAprobacion(Dinero(10000, 'EUR')),
        );

  /// Todo en memoria: ideal para tests y demos.
  factory ComposicionGastos.enMemoria({
    Reloj? reloj,
    Notificador? notificador,
    PoliticaAprobacion? politica,
  }) {
    // TODO: cablea RelojFijo (por defecto 2026-01-01),
    // RepositorioGastosEnMemoria y NotificadorEnMemoria.
    throw UnimplementedError('Implementa el cableado en memoria');
  }

  /// Persistencia JSON sobre cualquier `Almacen`.
  factory ComposicionGastos.persistente({
    required Almacen almacen,
    Reloj? reloj,
    Notificador? notificador,
    PoliticaAprobacion? politica,
  }) {
    // TODO: cablea RepositorioGastosJson sobre el almacén recibido.
    throw UnimplementedError('Implementa el cableado persistente');
  }

  /// Reloj real, archivo y consola.
  factory ComposicionGastos.produccion({
    required String ruta,
    PoliticaAprobacion? politica,
  }) {
    // TODO: cablea RelojSistema, RepositorioGastosJson con AlmacenArchivo
    // y NotificadorConsola.
    throw UnimplementedError('Implementa el cableado de producción');
  }
}
