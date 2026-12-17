import 'dart:convert';
import 'dart:io';

/// Comprueba la guía y la convención sin revelar contenido de las soluciones.
void main() {
  final Uri base = Platform.script.resolve('./');
  final Uri raiz = base.resolve('../');
  final List<String> fallos = <String>[];

  final File guia = File.fromUri(base.resolve('guia/README.md'));
  if (!guia.existsSync()) {
    fallos.add('guía: archivo presente');
  } else {
    final String contenido = guia.readAsStringSync();
    for (final String tipo in <String>[
      'classDiagram',
      'sequenceDiagram',
      'stateDiagram',
      'flowchart',
    ]) {
      if (!contenido.contains(tipo)) {
        fallos.add('guía: tipo $tipo');
      }
    }
    final RegExp enlace = RegExp(r'\]\((\.{2}/[^)]+)\)');
    for (final RegExpMatch coincidencia in enlace.allMatches(contenido)) {
      final Uri destino = base.resolve('guia/${coincidencia.group(1)}');
      if (!File.fromUri(destino).existsSync()) {
        fallos.add('guía: enlace ${coincidencia.group(1)}');
      }
    }
  }

  final File convencion = File.fromUri(base.resolve('guia/convencion.md'));
  if (!convencion.existsSync()) {
    fallos.add('convención: archivo presente');
  } else {
    final String texto = convencion.readAsStringSync();
    for (final String prefijo in <String>['Rnn', 'Enn', 'Snn', 'Tnn']) {
      if (!texto.contains(prefijo)) {
        fallos.add('convención: $prefijo');
      }
    }
  }

  final File ejemplo =
      File.fromUri(base.resolve('guia/ejemplo_elementos.json'));
  if (!ejemplo.existsSync()) {
    fallos.add('ejemplo: archivo presente');
  } else {
    try {
      final Object? datos = jsonDecode(ejemplo.readAsStringSync());
      if (datos is! Map<String, dynamic>) {
        fallos.add('ejemplo: objeto JSON');
      }
    } on FormatException {
      fallos.add('ejemplo: JSON válido');
    }
  }

  final File documentacion = File.fromUri(raiz.resolve('../docs/MAESTRIA.md'));
  if (!documentacion.existsSync() ||
      !documentacion.readAsStringSync().contains('Rnn')) {
    fallos.add('documentación: convención Rnn');
  }

  stdout.writeln('Guía de modelado');
  if (fallos.isEmpty) {
    stdout.writeln('  [OK] guía, convención y ejemplo');
    exit(0);
  }
  for (final String fallo in fallos) {
    stdout.writeln('  [FALLO] $fallo');
  }
  exit(1);
}
