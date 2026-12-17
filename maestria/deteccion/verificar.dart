import 'dart:io';

/// Catálogo de casos en orden estable.
const List<String> casos = <String>[
  '01-igualdad-sin-hashcode',
  '02-sustitucion-lsp',
  '03-reloj-oculto-dominio',
  '04-suscripcion-stream',
  '05-copia-superficial',
  '06-constructor-sin-validacion',
  '07-dependencia-infraestructura',
  '08-valor-anulable',
];

/// Ejecuta los ocho verificadores y resume solo el resultado de cada caso.
Future<void> main() async {
  final Directory raiz = Directory.fromUri(Platform.script.resolve('../../'));
  final List<String> fallos = <String>[];

  for (final String caso in casos) {
    final String ruta = 'maestria/deteccion/casos/$caso/verificar.dart';
    final ProcessResult resultado = await Process.run(
      'dart',
      <String>['run', ruta],
      workingDirectory: raiz.path,
    );
    if (resultado.exitCode == 0) {
      stdout.writeln('OK   $caso');
    } else {
      stdout.writeln('FALLO $caso');
      fallos.add(caso);
    }
  }

  if (fallos.isEmpty) {
    stdout.writeln('OK: 8 casos de detección resueltos.');
    return;
  }
  stdout.writeln('${fallos.length} casos sin resolver.');
  exitCode = 1;
}
