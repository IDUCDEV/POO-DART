import 'dart:async';
import 'dart:io';

/// Número mínimo de preguntas que el estudiante debe registrar.
const int preguntasMinimas = 3;

/// Apartados obligatorios de un ADR breve.
const List<String> apartadosAdr = <String>[
  'Decisión',
  'Alternativa descartada',
  'Consecuencias',
];

/// Resultado de ejecutar el contrato anterior como proceso hijo.
enum EstadoContrato { verde, regresion, noEjecutable }

/// Ejecuta el test de aceptación del proyecto original como proceso hijo.
///
/// La salida del proceso no se reimprime: el verificador informa solo del
/// resultado y distingue una regresión de un test que no pudo ejecutarse.
Future<EstadoContrato> estadoContrato(Directory raiz, String rutaTest) async {
  final File archivo = File.fromUri(raiz.uri.resolve(rutaTest));
  if (!archivo.existsSync()) {
    return EstadoContrato.noEjecutable;
  }
  try {
    final ProcessResult resultado = await Process.run(
      'dart',
      <String>['test', rutaTest],
      workingDirectory: raiz.path,
    ).timeout(const Duration(seconds: 120));
    return resultado.exitCode == 0
        ? EstadoContrato.verde
        : EstadoContrato.regresion;
  } on ProcessException {
    return EstadoContrato.noEjecutable;
  } on TimeoutException {
    return EstadoContrato.noEjecutable;
  }
}

/// Comodidad para comprobaciones que solo necesitan saber si está en verde.
Future<bool> contratoEnVerde(Directory raiz, String rutaTest) async {
  return await estadoContrato(raiz, rutaTest) == EstadoContrato.verde;
}

/// Estado de una verificación ciega de cambio de requisitos.
class VerificacionAmbiguedad {
  VerificacionAmbiguedad(this._titulo);

  final String _titulo;
  final List<String> _cumplidos = <String>[];
  final List<String> _fallos = <String>[];

  /// Registra un criterio comprobado directamente.
  void anadir(String nombre, bool cumple) {
    (cumple ? _cumplidos : _fallos).add(nombre);
  }

  /// Registra una comprobación comportamental sobre la entrega.
  void comprobar(String nombre, bool Function() prueba) {
    try {
      anadir(nombre, prueba());
    } catch (_) {
      anadir(nombre, false);
    }
  }

  /// Cuenta preguntas no vacías sin leer ninguna fuente de respuestas.
  void comprobarPreguntas(Uri base) {
    final File archivo = File.fromUri(base.resolve('preguntas.md'));
    if (!archivo.existsSync()) {
      anadir('preguntas: archivo presente', false);
      return;
    }
    final RegExp entrada = RegExp(r'^\s*(?:[-*]|\d+[.)])\s+(.+)$');
    int contadas = 0;
    for (final String linea in archivo.readAsStringSync().split(RegExp(r'\r?\n'))) {
      final RegExpMatch? coincidencia = entrada.firstMatch(linea);
      if (coincidencia == null) {
        continue;
      }
      final String texto = coincidencia.group(1)!.trim();
      if (texto.isEmpty || texto == 'PENDIENTE') {
        continue;
      }
      contadas++;
    }
    anadir('preguntas: al menos tres', contadas >= preguntasMinimas);
  }

  /// Comprueba por estructura los tres apartados del ADR.
  void comprobarAdr(Uri base) {
    final File archivo = File.fromUri(base.resolve('decisiones.md'));
    if (!archivo.existsSync()) {
      anadir('ADR: archivo presente', false);
      return;
    }
    final String contenido = archivo.readAsStringSync();
    for (final String apartado in apartadosAdr) {
      anadir('ADR: apartado $apartado', _tieneContenido(contenido, apartado));
    }
  }

  /// Ejecuta primero el contrato anterior. Si falla, la entrega no se evalúa.
  Future<bool> verificarContrato(Directory raiz, String rutaTest) async {
    final EstadoContrato estado = await estadoContrato(raiz, rutaTest);
    switch (estado) {
      case EstadoContrato.verde:
        anadir('contrato anterior en verde', true);
        break;
      case EstadoContrato.regresion:
        anadir('contrato anterior: regresión detectada', false);
        break;
      case EstadoContrato.noEjecutable:
        anadir('contrato anterior: no se pudo ejecutar', false);
        break;
    }
    return estado == EstadoContrato.verde;
  }

  /// Imprime solo criterios y cierra con 0 o 1.
  void terminar() {
    stdout.writeln(_titulo);
    stdout.writeln(
      'Cumplidos: ${_cumplidos.length}/${_cumplidos.length + _fallos.length}',
    );
    for (final String nombre in _cumplidos) {
      stdout.writeln('  [OK] $nombre');
    }
    for (final String nombre in _fallos) {
      stdout.writeln('  [FALLO] $nombre');
    }
    exit(_fallos.isEmpty ? 0 : 1);
  }

  static bool _tieneContenido(String contenido, String apartado) {
    final List<String> lineas = contenido.split(RegExp(r'\r?\n'));
    int inicio = -1;
    for (int indice = 0; indice < lineas.length; indice++) {
      if (lineas[indice].trim().startsWith('## ')) {
        if (inicio >= 0 &&
            _esApartado(lineas[inicio], apartado) &&
            _hayTexto(lineas, inicio + 1, indice)) {
          return true;
        }
        inicio = indice;
      }
    }
    if (inicio >= 0 &&
        _esApartado(lineas[inicio], apartado) &&
        _hayTexto(lineas, inicio + 1, lineas.length)) {
      return true;
    }
    return false;
  }

  static bool _esApartado(String cabecera, String apartado) {
    final String titulo = cabecera.trim();
    return titulo == '## $apartado';
  }

  static bool _hayTexto(List<String> lineas, int desde, int hasta) {
    for (int indice = desde; indice < hasta; indice++) {
      final String texto = lineas[indice].trim();
      if (texto.isEmpty ||
          texto == 'PENDIENTE' ||
          texto.startsWith('#') ||
          texto.startsWith('<!--')) {
        continue;
      }
      return true;
    }
    return false;
  }
}
