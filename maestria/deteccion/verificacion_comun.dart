import 'dart:io';

/// Identificadores estables de las ocho familias de defecto del catálogo.
const List<String> identificadoresDefecto = <String>[
  'EQ-01',
  'LSP-01',
  'RELOJ-01',
  'STREAM-01',
  'COPIA-01',
  'CTOR-01',
  'CAPA-01',
  'NULL-01',
];

/// Campos obligatorios de toda respuesta, en el orden de la plantilla.
const List<String> camposRespuesta = <String>[
  'ID',
  'LINEA',
  'PRINCIPIO',
  'CONSECUENCIA',
  'CORRECCION',
];

/// Estado de una verificación ciega: aciertos, fallos y pistas autorreportadas.
class Verificacion {
  Verificacion(this._idEsperado);

  final String _idEsperado;
  final List<String> _cumplidos = <String>[];
  final List<String> _fallos = <String>[];
  String _pistas = '0';

  /// Registra una comprobación comportamental del parche.
  void comprobar(String nombre, bool Function() prueba) {
    try {
      anadir(nombre, prueba());
    } catch (_) {
      anadir(nombre, false);
    }
  }

  /// Registra directamente un criterio cumplido o incumplido.
  void anadir(String nombre, bool cumple) {
    (cumple ? _cumplidos : _fallos).add(nombre);
  }

  /// Parsea `respuesta.md` sin revelar el identificador esperado al fallar.
  Future<void> leerRespuesta(Uri base) async {
    final File archivo = File.fromUri(base.resolve('respuesta.md'));
    if (!archivo.existsSync()) {
      anadir('respuesta.md presente', false);
      return;
    }
    anadir('respuesta.md presente', true);
    final String contenido = archivo.readAsStringSync();

    for (final String campo in camposRespuesta) {
      final String? valor = _valor(contenido, campo);
      anadir('respuesta: campo $campo completado', valor != null && valor.isNotEmpty);
    }

    final String? id = _valor(contenido, 'ID');
    if (id != null && id.isNotEmpty) {
      anadir('respuesta: identificador del caso', id == _idEsperado);
    }

    final RegExpMatch? coincidencia = RegExp(
      r'^PISTAS_USADAS:[ \t]*(\d+)[ \t]*$',
      multiLine: true,
    ).firstMatch(contenido);
    if (coincidencia == null) {
      anadir('respuesta: PISTAS_USADAS registrado', false);
    } else {
      _pistas = coincidencia.group(1)!;
      anadir('respuesta: PISTAS_USADAS registrado', true);
    }
  }

  /// Imprime solo criterios y pistas, y cierra con 0 o 1.
  void terminar(String titulo) {
    stdout.writeln(titulo);
    stdout.writeln(
      'Cumplidos: ${_cumplidos.length}/${_cumplidos.length + _fallos.length}',
    );
    for (final String nombre in _cumplidos) {
      stdout.writeln('  [OK] $nombre');
    }
    for (final String nombre in _fallos) {
      stdout.writeln('  [FALLO] $nombre');
    }
    stdout.writeln('Pistas usadas: $_pistas');
    exit(_fallos.isEmpty ? 0 : 1);
  }

  static String? _valor(String contenido, String campo) {
    return RegExp(
      r'^-[ \t]*' + RegExp.escape(campo) + r':[ \t]*(.*)$',
      multiLine: true,
    ).firstMatch(contenido)?.group(1)?.trim();
  }
}
