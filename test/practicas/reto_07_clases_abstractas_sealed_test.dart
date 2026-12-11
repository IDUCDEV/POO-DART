import 'package:dart_poo_lab/practicas/solucion_07_clases_abstractas_sealed.dart';
import 'package:test/test.dart';

void main() {
  group('Reto 07 - Clases abstractas y sealed', () {
    test('calcula área de figuras concretas', () {
      const rect = Rectangulo(base: 4, altura: 3);
      const circ = Circulo(radio: 1);

      expect(rect.area(), 12);
      expect(circ.area(), closeTo(3.14159, 0.001));
      expect(rect.dibujar(), contains('Rectángulo'));
    });

    test('retorna variantes sealed y descripcion exhaustiva', () {
      final ok = calcularAreaSegura(const Rectangulo(base: 2, altura: 5));
      final error = calcularAreaSegura(null);

      expect(ok, isA<CalculoOk>());
      expect(error, isA<CalculoError>());
      expect(describirResultado(ok), contains('Área de Rectángulo'));
      expect(describirResultado(error), contains('No se recibió una figura'));
    });
  });
}
