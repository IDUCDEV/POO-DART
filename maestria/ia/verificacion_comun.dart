import 'dart:io';

/// Apartados obligatorios de un contrato de generación.
const List<String> apartadosContrato = <String>[
  'INTENCION',
  'INVARIANTES',
  'LIMITES',
  'CRITERIOS',
];

/// Apartados obligatorios del checklist de decisión.
const List<String> apartadosChecklist = <String>[
  'Decisión',
  'Alternativa descartada',
  'Consecuencia',
  'Cuándo no aplicar',
];

/// Suma sencilla del contenido para detectar cambios en `generado.dart`.
int checksum(String contenido) {
  int valor = 0;
  for (final int codigo in contenido.codeUnits) {
    valor = ((valor * 31) + codigo) & 0x7fffffff;
  }
  return valor;
}

/// Resultado de una verificación ciega de una kata de restricciones.
class VerificacionIa {
  VerificacionIa(this._titulo);

  final String _titulo;
  final List<String> _cumplidos = <String>[];
  final List<String> _fallos = <String>[];

  /// Registra un criterio comprobado directamente.
  void anadir(String nombre, bool cumple) {
    (cumple ? _cumplidos : _fallos).add(nombre);
  }

  /// Registra una comprobación sobre archivos sin revelar su contenido.
  void comprobar(String nombre, bool Function() prueba) {
    try {
      anadir(nombre, prueba());
    } catch (_) {
      anadir(nombre, false);
    }
  }

  /// Comprueba que el código generado dado no se ha editado.
  void comprobarGeneradoSinCambios(Uri base, int esperado) {
    comprobar('generado.dart sin cambios', () {
      final File archivo = File.fromUri(base.resolve('generado.dart'));
      return archivo.existsSync() &&
          checksum(archivo.readAsStringSync()) == esperado;
    });
  }

  /// Comprueba los cuatro apartados del contrato y el apartado asociado.
  void comprobarContrato(Uri base, String apartadoAsociado) {
    final File archivo = File.fromUri(base.resolve('contrato.md'));
    if (!archivo.existsSync()) {
      anadir('contrato: archivo presente', false);
      anadir('contrato: apartado asociado', false);
      return;
    }
    final String contenido = archivo.readAsStringSync();
    anadir('contrato: archivo presente', true);
    for (final String apartado in apartadosContrato) {
      anadir('contrato: apartado $apartado', _conContenido(contenido, apartado));
    }
    anadir(
      'contrato: apartado asociado',
      _conContenido(contenido, apartadoAsociado),
    );
  }

  /// Comprueba el identificador declarado y los cuatro apartados del checklist.
  void comprobarRevision(Uri base, String identificadorEsperado) {
    final File archivo = File.fromUri(base.resolve('revision.md'));
    if (!archivo.existsSync()) {
      anadir('revisión: archivo presente', false);
      anadir('revisión: identificador de la invariante', false);
      for (final String apartado in apartadosChecklist) {
        anadir('checklist: apartado $apartado', false);
      }
      return;
    }
    final String contenido = archivo.readAsStringSync();
    anadir('revisión: archivo presente', true);
    anadir(
      'revisión: identificador de la invariante',
      _identificador(contenido) == identificadorEsperado,
    );
    for (final String apartado in apartadosChecklist) {
      anadir('checklist: apartado $apartado', _conContenido(contenido, apartado));
    }
  }

  /// Imprime solo nombres de criterios y cierra con 0 o 1.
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

  static String _identificador(String contenido) {
    final RegExp marca = RegExp(
      r'^\s*(?:[-*]\s*)?ID\s*:\s*(\S+)',
      multiLine: true,
      caseSensitive: false,
    );
    return marca.firstMatch(contenido)?.group(1)?.trim() ?? '';
  }

  static bool _conContenido(String contenido, String apartado) {
    final List<String> lineas = contenido.split(RegExp(r'\r?\n'));
    int inicio = -1;
    for (int indice = 0; indice < lineas.length; indice++) {
      if (lineas[indice].trim().startsWith('## ')) {
        if (inicio >= 0 &&
            lineas[inicio].trim() == '## $apartado' &&
            _hayTexto(lineas, inicio + 1, indice)) {
          return true;
        }
        inicio = indice;
      }
    }
    if (inicio >= 0 &&
        lineas[inicio].trim() == '## $apartado' &&
        _hayTexto(lineas, inicio + 1, lineas.length)) {
      return true;
    }
    return false;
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
