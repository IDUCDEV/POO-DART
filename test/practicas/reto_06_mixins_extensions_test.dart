import 'package:dart_poo_lab/practicas/solucion_06_mixins_extensions.dart';
import 'package:test/test.dart';

void main() {
  group('Reto 06 - Mixins y Extensions', () {
    test('Documento registra historial al crear y actualizar contenido', () {
      final doc = Documento(id: 'doc-1', titulo: 'Guía', contenido: 'Borrador');

      doc.actualizarContenido('Final');

      expect(doc.contenido, 'Final');
      expect(doc.historial, hasLength(2));
      expect(doc.historial.first, contains('[doc-1]'));
      expect(doc.historial.last, contains('Borrador'));
      expect(doc.historial.last, contains('Final'));
    });

    test('Extension normaliza texto y genera etiqueta', () {
      const texto = '  Dart   POO   Avanzado  ';

      expect(texto.sinEspaciosExtra, 'Dart POO Avanzado');
      expect(texto.aEtiqueta(), 'dart-poo-avanzado');
    });
  });
}
