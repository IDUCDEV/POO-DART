import 'dart:io';

import 'verificacion_comun.dart';

/// Verifica por estructura el checklist de decisión de una ruta dada.
void main(List<String> argumentos) {
  final String ruta = argumentos.isEmpty
      ? 'maestria/ia/contratos/checklist_decision.md'
      : argumentos.first;
  final File archivo = File(ruta);
  if (!archivo.existsSync()) {
    stderr.writeln('No se encontró el checklist: $ruta');
    exit(2);
  }

  final String contenido = archivo.readAsStringSync();
  final VerificacionIa verificacion = VerificacionIa('Checklist de decisión');
  verificacion.anadir('checklist: archivo presente', true);
  for (final String apartado in apartadosChecklist) {
    final RegExp marca = RegExp(
      r'^##\s+' + RegExp.escape(apartado) + r'\s*$',
      multiLine: true,
    );
    final RegExpMatch? inicio = marca.firstMatch(contenido);
    if (inicio == null) {
      verificacion.anadir('checklist: apartado $apartado', false);
      continue;
    }
    final int desde = inicio.end;
    final RegExpMatch? siguiente = RegExp(r'^##\s', multiLine: true)
        .firstMatch(contenido.substring(desde));
    final int hasta = siguiente == null
        ? contenido.length
        : desde + siguiente.start;
    final String cuerpo = contenido.substring(desde, hasta);
    final bool conTexto = cuerpo
        .split(RegExp(r'\r?\n'))
        .any((String linea) => linea.trim().isNotEmpty && linea.trim() != 'PENDIENTE');
    verificacion.anadir('checklist: apartado $apartado', conTexto);
  }
  verificacion.terminar();
}
