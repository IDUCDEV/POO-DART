import 'dart:convert';
import 'dart:io';

/// Niveles de la matriz, de menor a mayor autonomía.
const List<String> niveles = <String>['N1', 'N2', 'N3', 'N4', 'N5'];

/// Eje adicional para las katas de restricciones con IA.
const String ejeIa = 'IA';

/// Detección y decisión dentro del eje de IA.
const List<String> nivelesIa = <String>['N3', 'N4'];

/// Eje adicional para los ejercicios de modelado.
const String ejeModelado = 'MODELADO';

/// Detección y decisión dentro del eje de modelado.
const List<String> nivelesModelado = <String>['N3', 'N4'];

/// Tiempo máximo de ejecución de cada verificador.
const Duration limiteVerificador = Duration(seconds: 60);

/// Una entrada del manifiesto de evidencia.
class Evidencia {
  const Evidencia({
    required this.competencia,
    required this.nivel,
    required this.verificador,
    required this.criterio,
    this.eje = '',
    this.niveles = const <String>[],
  });

  final String competencia;
  final String nivel;
  final String verificador;
  final String criterio;
  final String eje;
  final List<String> niveles;

  /// Niveles que cubre esta evidencia; por defecto solo [nivel].
  List<String> get nivelesCubiertos =>
      niveles.isEmpty ? <String>[nivel] : niveles;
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
    stderr
        .writeln('Faltan archivos del tier: evidencia.json o COMPETENCIAS.md.');
    exit(2);
  }

  final Map<String, String> nombres =
      _nombresDeMatriz(matriz.readAsStringSync());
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
      'verificador',
      'criterio',
    ]) {
      final Object? valor = entrada[clave];
      if (valor is! String || valor.trim().isEmpty) {
        errores.add('falta "$clave" en una evidencia');
      }
    }

    final Object? competencia = entrada['competencia'];
    final Object? eje = entrada['eje'] ?? '';
    if (eje is! String ||
        (eje.isNotEmpty && eje != ejeIa && eje != ejeModelado)) {
      errores.add('eje desconocido "$eje" en una evidencia');
      continue;
    }
    if (competencia is! String || !nombres.containsKey(competencia)) {
      errores.add('la competencia $competencia no aparece en la matriz');
    }

    if (eje == ejeIa || eje == ejeModelado) {
      final List<String> nivelesDelEje =
          eje == ejeIa ? nivelesIa : nivelesModelado;
      final Object? cubiertas = entrada['niveles'];
      if (cubiertas is! List<dynamic> ||
          cubiertas.length != nivelesDelEje.length ||
          !nivelesDelEje.every((String nivel) => cubiertas.contains(nivel))) {
        errores.add(
          'el eje $eje debe declarar los niveles ${nivelesDelEje.join(" y ")}',
        );
      }
      if (competencia is String && !vistos.add('$competencia/$eje')) {
        errores.add('eje $eje duplicado en $competencia');
      }
      continue;
    }

    final Object? nivel = entrada['nivel'];
    if (nivel is! String) {
      errores.add('falta "nivel" en una evidencia');
      continue;
    }
    if (!niveles.contains(nivel)) {
      errores.add('nivel desconocido "$nivel" en $competencia');
    }
    if (competencia is String && !vistos.add('$competencia/$nivel')) {
      errores.add('nivel duplicado $competencia/$nivel');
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
  final Map<String, List<Evidencia>> porCompetencia =
      <String, List<Evidencia>>{};
  final Map<String, List<Evidencia>> iaPorCompetencia =
      <String, List<Evidencia>>{};
  final Map<String, List<Evidencia>> modeladoPorCompetencia =
      <String, List<Evidencia>>{};
  for (final Object? entrada in entradas) {
    final Map<String, dynamic> mapa = entrada! as Map<String, dynamic>;
    final Evidencia evidencia = Evidencia(
      competencia: mapa['competencia']! as String,
      nivel: mapa['nivel'] as String? ?? '',
      verificador: mapa['verificador']! as String,
      criterio: mapa['criterio']! as String,
      eje: mapa['eje'] as String? ?? '',
      niveles: (mapa['niveles'] as List<dynamic>? ?? const <dynamic>[])
          .map((Object? nivel) => nivel! as String)
          .toList(growable: false),
    );
    if (evidencia.eje == ejeIa) {
      iaPorCompetencia
          .putIfAbsent(evidencia.competencia, () => <Evidencia>[])
          .add(evidencia);
    } else if (evidencia.eje == ejeModelado) {
      modeladoPorCompetencia
          .putIfAbsent(evidencia.competencia, () => <Evidencia>[])
          .add(evidencia);
    } else {
      porCompetencia
          .putIfAbsent(evidencia.competencia, () => <Evidencia>[])
          .add(evidencia);
    }
  }

  stdout.writeln('Progreso de maestría');
  _cabecera();
  await _informarGrupo(porCompetencia, niveles, nombres, raiz, '');
  if (iaPorCompetencia.isNotEmpty) {
    stdout.writeln();
    stdout.writeln('Restricciones con IA (N3 detección, N4 decisión)');
    _cabecera();
    await _informarGrupo(iaPorCompetencia, nivelesIa, nombres, raiz, ejeIa);
  }
  if (modeladoPorCompetencia.isNotEmpty) {
    stdout.writeln();
    stdout.writeln('Modelado (N3 detección, N4 decisión)');
    _cabecera();
    await _informarGrupo(
      modeladoPorCompetencia,
      nivelesModelado,
      nombres,
      raiz,
      ejeModelado,
    );
  }

  final Map<String, int> reservadas = <String, int>{};
  final Iterable<List<Evidencia>> grupos = <List<Evidencia>>[
    ...porCompetencia.values,
    ...iaPorCompetencia.values,
    ...modeladoPorCompetencia.values,
  ];
  for (final List<Evidencia> grupo in grupos) {
    for (final Evidencia evidencia in grupo) {
      final List<String> argumentos =
          evidencia.verificador.split(RegExp(r'\s+')).sublist(1);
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

/// Imprime la cabecera común de los informes.
void _cabecera() {
  stdout.writeln('Competencia                     Nivel   Siguiente evidencia');
  stdout.writeln('-' * 100);
}

/// Informa de un eje: el normal usa [niveles] y los adicionales sus propios.
Future<void> _informarGrupo(
  Map<String, List<Evidencia>> porCompetencia,
  List<String> nivelesDelEje,
  Map<String, String> nombres,
  String raiz,
  String eje,
) async {
  for (final MapEntry<String, List<Evidencia>> grupo
      in porCompetencia.entries) {
    stderr.writeln('Comprobando ${grupo.key}...');
    final String nombre = nombres[grupo.key] ?? grupo.key;
    final String etiqueta = eje.isEmpty
        ? '${grupo.key} $nombre'
        : '${grupo.key} $nombre ${eje == ejeIa ? 'IA' : 'Modelado'}';
    final Map<String, EstadoEvidencia> estados = <String, EstadoEvidencia>{};

    int alcanzado = -1;
    String siguiente = 'completa';
    for (int indice = 0; indice < nivelesDelEje.length; indice++) {
      final String nivel = nivelesDelEje[indice];
      Evidencia? evidencia;
      for (final Evidencia candidata in grupo.value) {
        if (candidata.nivelesCubiertos.contains(nivel)) {
          evidencia = candidata;
          break;
        }
      }
      if (evidencia == null) {
        siguiente = '$nivel: sin evidencia declarada';
        break;
      }
      final String clave = '${evidencia.competencia}/${evidencia.eje}/'
          '${evidencia.verificador}';
      EstadoEvidencia estado = estados[clave] ?? EstadoEvidencia.pendiente;
      if (!estados.containsKey(clave)) {
        estado = await _intentar(evidencia, raiz);
        estados[clave] = estado;
      }
      if (estado == EstadoEvidencia.lograda) {
        alcanzado = indice;
        continue;
      }
      final String estadoTexto =
          estado == EstadoEvidencia.pendiente ? 'pendiente' : 'no superada';
      siguiente = '$nivel: ${_ciego(evidencia.criterio)} ($estadoTexto)';
      break;
    }

    final String nivelTexto = alcanzado < 0
        ? '—'
        : eje.isNotEmpty && alcanzado == 1
            ? 'N3+N4'
            : nivelesDelEje[alcanzado];
    stdout.writeln(
      '${_cortar(etiqueta, 32).padRight(32)}${nivelTexto.padRight(8)}'
      '${_cortar(siguiente, 58)}',
    );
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
    if (resultado.exitCode == 0) {
      return EstadoEvidencia.lograda;
    }
    // El verificador de Flutter usa este código cuando falta el SDK.
    if (resultado.exitCode == 3) {
      return EstadoEvidencia.pendiente;
    }
    return EstadoEvidencia.noSuperada;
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
