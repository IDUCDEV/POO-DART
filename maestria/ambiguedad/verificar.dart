import 'dart:io';

/// Catálogo de ejercicios en orden estable.
const List<String> ejercicios = <String>[
  '01-biblioteca-moneda',
  '02-tarifas-cobertura',
  '03-capstone-auditoria',
];

/// Ejecuta los tres verificadores y resume solo el resultado de cada ejercicio.
Future<void> main() async {
  final Directory raiz = Directory.fromUri(Platform.script.resolve('../../'));
  final List<String> fallos = <String>[];

  for (final String ejercicio in ejercicios) {
    final ProcessResult resultado = await Process.run(
      'dart',
      <String>['run', 'maestria/ambiguedad/$ejercicio/verificar.dart'],
      workingDirectory: raiz.path,
    );
    if (resultado.exitCode == 0) {
      stdout.writeln('OK   $ejercicio');
    } else {
      stdout.writeln('FALLO $ejercicio');
      fallos.add(ejercicio);
    }
  }

  if (fallos.isEmpty) {
    stdout.writeln('OK: 3 ejercicios de ambigüedad resueltos.');
    return;
  }
  stdout.writeln('${fallos.length} ejercicios sin resolver.');
  exitCode = 1;
}
