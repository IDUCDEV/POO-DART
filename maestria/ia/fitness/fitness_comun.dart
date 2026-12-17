import 'dart:io';

/// Salida de un fitness test: nombra reglas, nunca muestra la solución.
class ResultadoFitness {
  ResultadoFitness(this._regla);

  final String _regla;
  final List<String> _fallos = <String>[];

  /// Registra una comprobación sobre el código leído como texto.
  void comprobar(String nombre, bool cumple) {
    if (!cumple) {
      _fallos.add(nombre);
    }
  }

  /// Imprime el resultado y cierra con 0 o 1.
  void terminar() {
    stdout.writeln(_regla);
    if (_fallos.isEmpty) {
      stdout.writeln('OK: regla cumplida.');
      return;
    }
    for (final String nombre in _fallos) {
      stdout.writeln('  [FALLO] $nombre');
    }
    exit(1);
  }
}

/// Lee como texto la ruta declarada; sin argumentos usa la muestra limpia.
String leerCodigo(List<String> argumentos, String rutaPorDefecto) {
  final String ruta = argumentos.isEmpty ? rutaPorDefecto : argumentos.first;
  final File archivo = File(ruta);
  if (!archivo.existsSync()) {
    stderr.writeln('No se encontró la ruta declarada: $ruta');
    exit(2);
  }
  return archivo.readAsStringSync();
}

/// Ruta de la muestra que cumple las cuatro reglas.
const String rutaLimpia =
    'maestria/ia/fitness/muestras/dominio_limpio.dart';
