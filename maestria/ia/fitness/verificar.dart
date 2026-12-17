import 'dart:io';

/// Ejecuta los cuatro fitness tests contra la muestra limpia.
const List<String> reglas = <String>[
  'imports_prohibidos',
  'reloj_inyectado',
  'decision_exhaustiva',
  'constructor_privado',
];

Future<void> main() async {
  final Directory raiz = Directory.fromUri(Platform.script.resolve('../../../'));
  final List<String> fallos = <String>[];
  for (final String regla in reglas) {
    final ProcessResult resultado = await Process.run(
      'dart',
      <String>['run', 'maestria/ia/fitness/$regla.dart'],
      workingDirectory: raiz.path,
    );
    if (resultado.exitCode == 0) {
      stdout.writeln('OK   $regla');
    } else {
      stdout.writeln('FALLO $regla');
      fallos.add(regla);
    }
  }
  if (fallos.isEmpty) {
    stdout.writeln('OK: dominio aislado según las cuatro reglas.');
    return;
  }
  stdout.writeln('${fallos.length} reglas incumplidas.');
  exitCode = 1;
}
