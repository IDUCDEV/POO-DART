import 'package:dart_poo_lab/practicas/solucion_06_mixins_extensions.dart';

void main() {
  final doc = Documento(
    id: 'doc-1',
    titulo: 'Guía POO',
    contenido: 'Borrador inicial',
  );

  doc.actualizarContenido('Versión revisada');
  doc.actualizarContenido('Versión final');

  final etiqueta = '  Dart   POO   Avanzado  '.aEtiqueta();

  print('Título: ${doc.titulo}');
  print('Contenido: ${doc.contenido}');
  print('Etiqueta: $etiqueta');
  print('Historial:');
  for (final evento in doc.historial) {
    print('- $evento');
  }
}
