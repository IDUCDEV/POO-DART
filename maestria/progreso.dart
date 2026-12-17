import 'dart:convert';
import 'dart:io';

/// Niveles de la matriz, de menor a mayor autonomía.
const List<String> niveles = <String>['N1', 'N2', 'N3', 'N4', 'N5'];

/// Tiempo máximo de ejecución de cada verificador.
const Duration limiteVerificador = Duration(seconds: 60);

/// Una entrada del manifiesto de evidencia.
class Evidencia {
  const Evidencia({
    required this.competencia,
    required this.nivel,
    required this.verificador,
    required this.criterio,
  });

  final String competencia;
  final String nivel;
  final String verificador;
  final String criterio;
}

/// Estado de una evidencia después de intentarla.
enum EstadoEvidencia { lograda, noSuperada, pendiente }

Future<void> main(List<String> argumentos) async {
  final File manifiesto = File.fromUri(
    Platform.script.resolve('evidencia.json'),
  );
  final File matriz = File.fromUri(
    Platform.script.resolve('COMPETENCIAS.md'),
  );
  final String raiz = Directory.fromUri(Platform.script.resolve('../')).path;

  if (!manifiesto.existsSync() || !matriz.existsSync()) {
    stderr.writeln('Faltan archivos del tier: evidencia.json o COMPETENCIAS.md.');
    exit(2);
  }

  final Map<String, String> nombres = _nombresDeMatriz(matriz.readAsStringSync());
  final Map<String, dynamic> decoded;
  try {
    decoded = jsonDecode(manifiesto.readAsStringSync()) as Map<String, dynamic>;
  } on FormatException catch (error) {
    stderr.writeln('evidencia.json no es JSON válido: ${error.message}');
    exit(2);
  }

  final List<String> problemas = _validar(decoded, nombres);
  if (argumentos.contains('--validar')) {
    if (problemas.isNotEmpty) {
      for (final String problema in problemas) {
        stderr.writeln('Error: $problema');
      }
      exit(1);
    }
    final List<dynamic> entradas = decoded['evidencias'] as List<dynamic>;
    stdout.writeln(
      'OK: manifiesto y matriz coherentes (${entradas.length} evidencias, '
      '${nombres.length} competencias).',
    );
    return;
  }

  if (problemas.isNotEmpty) {
    for (final String problema in problemas) {
      stderr.writeln('Error: $problema');
    }
    exit(2);
  }

  await _informar(decoded['evidencias'] as List<dynamic>, nombres, raiz);
}

/// Extrae el identificador y el nombre de cada fila de la matriz.
Map<String, String> _nombresDeMatriz(String contenido) {
  final Map<String, String> nombres = <String, String>{};
  final RegExp fila = RegExp(
    r'^\|\s*(C\d{2})\s*\|\s*([^|]+?)\s*\|',
    multiLine: true,
  );
  for (final RegExpMatch coincidencia in fila.allMatches(contenido)) {
    nombres[coincidencia.group(1)!] = coincidencia.group(2)!;
  }
  return nombres;
}

/// Comprueba la forma del manifiesto y su coherencia con la matriz.
List<String> _validar(
  Map<String, dynamic> decoded,
  Map<String, String> nombres,
) {
  final List<String> errores = <String>[];
  if (decoded['version'] != 1) {
    errores.add('la versión del manifiesto debe ser 1');
  }

  final Object? entradas = decoded['evidencias'];
  if (entradas is! List<dynamic>) {
    errores.add('falta la lista "evidencias"');
    return errores;
  }

  final Set<String> vistos = <String>{};
  for (final Object? entrada in entradas) {
    if (entrada is! Map<String, dynamic>) {
      errores.add('cada evidencia debe ser un objeto');
      continue;
    }
    for (final String clave in <String>[
      'competencia',
      'nivel',
      'verificador',
      'criterio',
    ]) {
      final Object? valor = entrada[clave];
      if (valor is! String || valor.trim().isEmpty) {
        errores.add('falta "$clave" en una evidencia');
      }
    }

    final Object? competencia = entrada['competencia'];
    final Object? nivel = entrada['nivel'];
    if (competencia is! String || nivel is! String) {
      continue;
    }
    if (!niveles.contains(nivel)) {
      errores.add('nivel desconocido "$nivel" en $competencia');
    }
    if (!vistos.add('$competencia/$nivel')) {
      errores.add('nivel duplicado $competencia/$nivel');
    }
    if (!nombres.containsKey(competencia)) {
      errores.add('la competencia $competencia no aparece en la matriz');
    }
  }
  return errores;
}

/// Imprime una fila por competencia con su nivel alcanzado y su siguiente paso.
Future<void> _informar(
  List<dynamic> entradas,
  Map<String, String> nombres,
  String raiz,
) async {
  final Map<String, List<Evidencia>> porCompetencia = <String, List<Evidencia>>{};
  for (final Object? entrada in entradas) {
    final Map<String, dynamic> mapa = entrada! as Map<String, dynamic>;
    final Evidencia evidencia = Evidencia(
      competencia: mapa['competencia']! as String,
      nivel: mapa['nivel']! as String,
      verificador: mapa['verificador']! as String,
      criterio: mapa['criterio']! as String,
    );
    porCompetencia.putIfAbsent(evidencia.competencia, () => <Evidencia>[])
        .add(evidencia);
  }

  stdout.writeln('Progreso de maestría');
  stdout.writeln('Competencia                     Nivel   Siguiente evidencia');
  stdout.writeln('-' * 100);

  for (final MapEntry<String, List<Evidencia>> grupo in porCompetencia.entries) {
    stderr.writeln('Comprobando ${grupo.key}...');
    final String nombre = nombres[grupo.key] ?? grupo.key;
    final String etiqueta = '${grupo.key} $nombre';
    final Map<String, Evidencia> porNivel = <String, Evidencia>{
      for (final Evidencia evidencia in grupo.value) evidencia.nivel: evidencia,
    };

    int alcanzado = -1;
    String siguiente = 'completa';
    for (int indice = 0; indice < niveles.length; indice++) {
      final Evidencia? evidencia = porNivel[niveles[indice]];
      if (evidencia == null) {
        siguiente = '${niveles[indice]}: sin evidencia declarada';
        break;
      }
      final EstadoEvidencia estado = await _intentar(evidencia, raiz);
      if (estado == EstadoEvidencia.lograda) {
        alcanzado = indice;
        continue;
      }
      final String estadoTexto = estado == EstadoEvidencia.pendiente
          ? 'pendiente'
          : 'no superada';
      siguiente = '${evidencia.nivel}: ${_ciego(evidencia.criterio)} '
          '($estadoTexto)';
      break;
    }

    final String nivelTexto = alcanzado < 0 ? '—' : niveles[alcanzado];
    stdout.writeln(
      '${_cortar(etiqueta, 32).padRight(32)}${nivelTexto.padRight(8)}'
      '${_cortar(siguiente, 58)}',
    );
  }

  final Map<String, int> reservadas = <String, int>{};
  for (final List<Evidencia> grupo in porCompetencia.values) {
    for (final Evidencia evidencia in grupo) {
      final List<String> argumentos = evidencia.verificador
          .split(RegExp(r'\s+'))
          .sublist(1);
      final String? ruta = _rutaDeVerificador(argumentos);
      if (ruta == null) {
        continue;
      }
      final File archivo = File('$raiz${Platform.pathSeparator}$ruta');
      if (!archivo.existsSync()) {
        reservadas[ruta] = (reservadas[ruta] ?? 0) + 1;
      }
    }
  }
  if (reservadas.isNotEmpty) {
    stdout.writeln();
    stdout.writeln('Evidencia reservada a cambios posteriores (pendiente):');
    for (final MapEntry<String, int> reserva in reservadas.entries) {
      stdout.writeln('  ${reserva.key}: ${reserva.value}');
    }
  }
}

/// Ejecuta el verificador declarado y devuelve solo su estado.
Future<EstadoEvidencia> _intentar(Evidencia evidencia, String raiz) async {
  final List<String> partes = evidencia.verificador.split(RegExp(r'\s+'));
  if (partes.length < 2) {
    return EstadoEvidencia.pendiente;
  }
  final String ejecutable = partes.first;
  final List<String> argumentos = partes.sublist(1);
  final String? ruta = _rutaDeVerificador(argumentos);
  if (ruta == null) {
    return EstadoEvidencia.noSuperada;
  }
  final File archivo = File('$raiz${Platform.pathSeparator}$ruta');
  if (!archivo.existsSync()) {
    return EstadoEvidencia.pendiente;
  }
  try {
    final ProcessResult resultado = await Process.run(
      ejecutable,
      argumentos,
      workingDirectory: raiz,
    ).timeout(limiteVerificador);
    return resultado.exitCode == 0
        ? EstadoEvidencia.lograda
        : EstadoEvidencia.noSuperada;
  } on ProcessException {
    return EstadoEvidencia.noSuperada;
  } on Object {
    return EstadoEvidencia.noSuperada;
  }
}

/// Localiza el archivo Dart que ejecuta un verificador del manifiesto.
String? _rutaDeVerificador(List<String> argumentos) {
  for (final String argumento in argumentos) {
    if (argumento.endsWith('.dart') && !argumento.startsWith('-')) {
      return argumento;
    }
  }
  return null;
}

/// Recorta una etiqueta para conservar el ancho de la tabla.
String _cortar(String texto, int ancho) {
  if (texto.length <= ancho) {
    return texto;
  }
  return '${texto.substring(0, ancho - 1)}…';
}

/// Impide que una ruta de referencia aparezca en el informe.
String _ciego(String texto) {
  return texto.replaceAll(RegExp(r'_referencia\S*'), '[omitido]');
}
