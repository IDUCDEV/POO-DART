import 'dart:convert';
import 'dart:io';

/// Forma canónica de un manifiesto de elementos.
class ManifiestoModelo {
  const ManifiestoModelo({
    required this.clases,
    required this.relaciones,
    required this.mensajes,
    required this.estados,
    required this.prohibidas,
    required this.api,
    required this.requisitos,
  });

  final List<String> clases;
  final List<String> relaciones;
  final List<String> mensajes;
  final List<String> estados;
  final List<String> prohibidas;
  final String api;
  final List<String> requisitos;

  /// Lee el manifiesto desde la ruta indicada.
  static ManifiestoModelo leer(String ruta) {
    final Object? datos = jsonDecode(File(ruta).readAsStringSync());
    if (datos is! Map<String, Object?>) {
      throw const FormatException('el manifiesto debe ser un objeto');
    }
    return ManifiestoModelo(
      clases: _lista(datos['clases']),
      relaciones: _lista(datos['relaciones']),
      mensajes: _lista(datos['mensajes']),
      estados: _lista(datos['estados']),
      prohibidas: _lista(datos['flechas_prohibidas']),
      api: datos['api'] as String? ?? '',
      requisitos: _lista(datos['requisitos']),
    );
  }

  static List<String> _lista(Object? valor) =>
      (valor as List<dynamic>? ?? const <dynamic>[])
          .map((Object? entrada) => entrada! as String)
          .toList(growable: false);
}

/// Resultado de una verificación ciega de un ejercicio de modelado.
class VerificacionModelo {
  VerificacionModelo(this._titulo);

  final String _titulo;
  final List<String> _cumplidos = <String>[];
  final List<String> _fallos = <String>[];

  /// Registra un criterio comprobado directamente.
  void anadir(String nombre, bool cumple) {
    (cumple ? _cumplidos : _fallos).add(nombre);
  }

  /// Registra una comprobación sin revelar el contenido inspeccionado.
  void comprobar(String nombre, bool Function() prueba) {
    try {
      anadir(nombre, prueba());
    } catch (_) {
      anadir(nombre, false);
    }
  }

  /// Comprueba la presencia literal de cada elemento declarado en el diagrama.
  void comprobarElementos(String diagrama, ManifiestoModelo manifiesto) {
    for (final String clase in manifiesto.clases) {
      anadir('elemento: clase $clase', _contiene(diagrama, clase));
    }
    for (final String relacion in manifiesto.relaciones) {
      anadir('elemento: relación $relacion', _contiene(diagrama, relacion));
    }
    for (final String mensaje in manifiesto.mensajes) {
      anadir('elemento: mensaje $mensaje', _contiene(diagrama, mensaje));
    }
    for (final String estado in manifiesto.estados) {
      anadir('elemento: estado $estado', _contiene(diagrama, estado));
    }
  }

  /// Comprueba que no aparezca ninguna flecha vetada por el manifiesto.
  void comprobarProhibidas(String diagrama, ManifiestoModelo manifiesto) {
    for (final String flecha in manifiesto.prohibidas) {
      anadir('regla: $flecha', !_contiene(diagrama, flecha));
    }
  }

  /// Comprueba que cada clase declarada exista como símbolo en la API.
  void comprobarApi(String api, ManifiestoModelo manifiesto) {
    for (final String clase in manifiesto.clases) {
      anadir(
        'API: $clase',
        RegExp(
          r'\b(class|enum|typedef)\s+' '${RegExp.escape(clase)}\\b',
        ).hasMatch(api),
      );
    }
  }

  /// Comprueba que la trazabilidad cubra todos los requisitos sin celdas vacías.
  void comprobarTrazabilidad(String texto, ManifiestoModelo manifiesto) {
    for (final String requisito in manifiesto.requisitos) {
      anadir(
        'trazabilidad: $requisito',
        RegExp(r'\|\s*' '${RegExp.escape(requisito)}' r'\s*\|').hasMatch(
              texto,
            ) &&
            !_filaVacia(texto, requisito),
      );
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

  /// Lee el diagrama o informa de su ausencia.
  String leerDiagrama(Uri base) {
    final File archivo = File.fromUri(base.resolve('diagrama.md'));
    if (!archivo.existsSync()) {
      anadir('diagrama: archivo presente', false);
      return '';
    }
    anadir('diagrama: archivo presente', true);
    return archivo.readAsStringSync();
  }

  /// Lee el API de referencia o informa de su ausencia.
  String leerApi(String raiz, String ruta) {
    final File archivo = File('$raiz${Platform.pathSeparator}$ruta');
    anadir('API: archivo presente', archivo.existsSync());
    return archivo.existsSync() ? archivo.readAsStringSync() : '';
  }

  /// Lee la trazabilidad o informa de su ausencia.
  String leerTrazabilidad(Uri base) {
    final File archivo = File.fromUri(base.resolve('trazabilidad.md'));
    if (!archivo.existsSync()) {
      anadir('trazabilidad: archivo presente', false);
      return '';
    }
    anadir('trazabilidad: archivo presente', true);
    return archivo.readAsStringSync();
  }

  static bool _contiene(String texto, String elemento) {
    final String normalizado = texto.replaceAll(RegExp(r'\s+'), ' ');
    final String buscado = elemento.replaceAll(RegExp(r'\s+'), ' ').trim();
    return normalizado.contains(buscado);
  }

  static bool _filaVacia(String texto, String requisito) {
    for (final String linea in texto.split(RegExp(r'\r?\n'))) {
      if (!linea.trim().startsWith('|')) {
        continue;
      }
      final List<String> celdas = linea
          .split('|')
          .map((String celda) => celda.trim())
          .toList();
      if (celdas.length < 6 || celdas[1] != requisito) {
        continue;
      }
      return celdas.sublist(2, 5).any((String celda) => celda.isEmpty);
    }
    return true;
  }
}
