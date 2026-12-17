import 'dart:io';

/// Comprobaciones ciegas del puente Flutter.
///
/// Solo informa de estados o fronteras incumplidos: no imprime la salida de
/// `flutter test`, ni la implementación de referencia, ni su ubicación.
const Map<String, String> pruebasPorEstado = <String, String>{
  'cargando_test.dart': 'cargando',
  'datos_test.dart': 'datos',
  'error_test.dart': 'error',
};

const List<String> importesProhibidos = <String>['dart:io', 'dart:convert'];

const String marcaReferencia = '_referencia';

/// Código devuelto cuando no hay SDK de Flutter disponible.
const int codigoPendiente = 3;

Future<void> main() async {
  final String raiz = Directory.fromUri(Platform.script.resolve('./')).path;
  final List<String> fallos = <String>[];

  fallos.addAll(_comprobarFrontera(raiz));
  fallos.addAll(await _comprobarEstados(raiz));

  stdout.writeln('Puente Flutter — verificación ciega');
  if (fallos.isEmpty) {
    stdout.writeln('  [OK] cargando, datos y error');
    stdout.writeln('  [OK] repositorio inyectado y frontera de imports');
    exit(0);
  }
  for (final String fallo in fallos) {
    stdout.writeln('  [FALLO] $fallo');
  }
  exit(1);
}

/// Comprueba que la entrega no importa E/S ni la referencia aislada.
List<String> _comprobarFrontera(String raiz) {
  final List<String> fallos = <String>[];
  for (final String relativo in <String>[
    'lib/entrega.dart',
    'lib/dominio.dart',
    'lib/estado_pantalla.dart',
  ]) {
    final File archivo = File('$raiz${Platform.pathSeparator}$relativo');
    if (!archivo.existsSync()) {
      fallos.add('archivo: $relativo');
      continue;
    }
    for (final String linea in archivo.readAsStringSync().split('\n')) {
      if (!linea.trimLeft().startsWith('import ')) {
        continue;
      }
      for (final String prohibido in importesProhibidos) {
        if (linea.contains(prohibido)) {
          fallos.add('frontera: $prohibido en $relativo');
        }
      }
    }
  }

  for (final String relativo in <String>[
    'lib',
    'test',
    'hidden',
  ]) {
    final Directory directorio =
        Directory('$raiz${Platform.pathSeparator}$relativo');
    if (!directorio.existsSync()) {
      continue;
    }
    for (final FileSystemEntity entidad
        in directorio.listSync(recursive: true)) {
      if (entidad is! File || !entidad.path.endsWith('.dart')) {
        continue;
      }
      if (entidad.readAsStringSync().contains(marcaReferencia)) {
        fallos.add('aislamiento: referencia en $relativo');
      }
    }
  }
  return fallos;
}

/// Ejecuta las comprobaciones de widget y nombra solo el estado incumplido.
Future<List<String>> _comprobarEstados(String raiz) async {
  final ProcessResult general;
  try {
    general = await Process.run(
      'flutter',
      <String>['test', 'hidden/'],
      workingDirectory: raiz,
    ).timeout(const Duration(minutes: 10));
  } on ProcessException {
    stdout.writeln('PENDIENTE: Flutter SDK no disponible.');
    exit(codigoPendiente);
  }

  if (general.exitCode == 0) {
    return <String>[];
  }

  final List<String> fallos = <String>[];
  for (final MapEntry<String, String> prueba in pruebasPorEstado.entries) {
    final ProcessResult resultado;
    try {
      resultado = await Process.run(
        'flutter',
        <String>['test', 'hidden/${prueba.key}'],
        workingDirectory: raiz,
      ).timeout(const Duration(minutes: 10));
    } on ProcessException {
      stdout.writeln('PENDIENTE: Flutter SDK no disponible.');
      exit(codigoPendiente);
    }
    if (resultado.exitCode != 0) {
      fallos.add('estado: ${prueba.value}');
    }
  }
  return fallos;
}
