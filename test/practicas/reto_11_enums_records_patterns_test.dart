import 'package:dart_poo_lab/practicas/solucion_11_enums_records_patterns.dart';
import 'package:test/test.dart';

void main() {
  group('Reto 11 - Enums, records y pattern matching', () {
    test('enum expone comportamiento y SLA', () {
      expect(NivelPrioridad.alta.slaHoras, 6);
      expect(NivelPrioridad.alta.requiereSeguimiento, isTrue);
      expect(NivelPrioridad.baja.requiereSeguimiento, isFalse);
    });

    test('calcula recargo y etiqueta usando records/pattern matching', () {
      const media = (cliente: 'Ana', monto: 100.0, prioridad: NivelPrioridad.media);
      const alta = (cliente: 'Luis', monto: 200.0, prioridad: NivelPrioridad.alta);

      expect(recargoPorPrioridad(media), 5);
      expect(recargoPorPrioridad(alta), 30);
      expect(etiquetaDespacho(alta), startsWith('URGENTE:Luis:230.00'));
      expect(resumenPedido(media).total, 105);
    });
  });
}
