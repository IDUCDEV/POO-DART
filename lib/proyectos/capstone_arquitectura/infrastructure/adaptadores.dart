// Capa de infraestructura: implementa los puertos con SDK y archivos.

import 'dart:convert';
import 'dart:io';

import '../application/ports.dart';
import '../domain/dinero.dart';
import '../domain/solicitud_gasto.dart';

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

  static Map<String, Object?> aJson(SolicitudGasto solicitud) =>
      <String, Object?>{
        'id': solicitud.id,
        'empleadoId': solicitud.empleadoId,
        'concepto': solicitud.concepto,
        'categoria': solicitud.categoria.name,
        'importeCentavos': solicitud.importe.centavos,
        'moneda': solicitud.importe.moneda,
        'creadaEn': solicitud.creadaEn.toIso8601String(),
        'estado': _estadoAJson(solicitud.estado),
      };

  static SolicitudGasto desdeJson(Map<String, Object?> json) => SolicitudGasto(
        id: _texto(json, 'id'),
        empleadoId: _texto(json, 'empleadoId'),
        concepto: _texto(json, 'concepto'),
        categoria: _categoria(_texto(json, 'categoria')),
        importe: Dinero(
          _entero(json, 'importeCentavos'),
          _texto(json, 'moneda'),
        ),
        creadaEn: _fecha(json['creadaEn']),
        estado: _estadoDesde(json['estado']),
      );

  static Map<String, Object?> _estadoAJson(EstadoSolicitud estado) =>
      switch (estado) {
        Pendiente() => <String, Object?>{'tipo': 'pendiente'},
        Aprobada(:final fecha, :final aprobadaPor) => <String, Object?>{
            'tipo': 'aprobada',
            'fecha': fecha.toIso8601String(),
            'aprobadaPor': aprobadaPor,
          },
        Rechazada(:final fecha, :final motivo) => <String, Object?>{
            'tipo': 'rechazada',
            'fecha': fecha.toIso8601String(),
            'motivo': motivo,
          },
      };

  static EstadoSolicitud _estadoDesde(Object? valor) {
    if (valor is! Map<String, Object?>) {
      throw const FormatException('Estado inválido');
    }
    final tipo = _texto(valor, 'tipo');
    return switch (tipo) {
      'pendiente' => const Pendiente(),
      'aprobada' => Aprobada(
          fecha: _fecha(valor['fecha']),
          aprobadaPor: _texto(valor, 'aprobadaPor'),
        ),
      'rechazada' => Rechazada(
          fecha: _fecha(valor['fecha']),
          motivo: _texto(valor, 'motivo'),
        ),
      _ => throw FormatException('Estado desconocido: $tipo'),
    };
  }

  static String _texto(Map<String, Object?> json, String clave) {
    final valor = json[clave];
    if (valor is! String || valor.trim().isEmpty) {
      throw FormatException('Campo inválido: $clave');
    }
    return valor;
  }

  static int _entero(Map<String, Object?> json, String clave) {
    final valor = json[clave];
    if (valor is! int) {
      throw FormatException('Campo inválido: $clave');
    }
    return valor;
  }

  static DateTime _fecha(Object? valor) {
    if (valor is! String) {
      throw const FormatException('Fecha inválida');
    }
    final fecha = DateTime.tryParse(valor);
    if (fecha == null) {
      throw FormatException('Fecha inválida: $valor');
    }
    return fecha;
  }

  static Categoria _categoria(String nombre) {
    for (final categoria in Categoria.values) {
      if (categoria.name == nombre) {
        return categoria;
      }
    }
    throw FormatException('Categoría desconocida: $nombre');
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
    final texto = almacen.leer();
    if (texto == null || texto.trim().isEmpty) {
      return;
    }
    final decodificado = jsonDecode(texto);
    if (decodificado is! List<Object?>) {
      throw const FormatException('El almacén debe contener una lista');
    }
    for (final item in decodificado) {
      if (item is! Map<String, Object?>) {
        throw const FormatException('Solicitud inválida en el almacén');
      }
      final solicitud = SolicitudGastoJson.desdeJson(item);
      _porId[solicitud.id] = solicitud;
    }
  }

  void _persistir() {
    final lista =
        _porId.values.map(SolicitudGastoJson.aJson).toList(growable: false);
    almacen.escribir(jsonEncode(lista));
  }
}
