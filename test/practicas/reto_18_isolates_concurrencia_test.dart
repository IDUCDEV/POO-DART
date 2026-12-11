import 'package:dart_poo_lab/practicas/solucion_18_isolates_concurrencia.dart';
import 'package:test/test.dart';

void main() {
  group('Reto 18 - Isolates y concurrencia', () {
    test('contarPrimos cuenta correctamente en un isolate', () async {
      // Act
      final total = await contarPrimos(30);

      // Assert
      expect(total, equals(10));
    });

    test('contarPrimos maneja límites pequeños', () async {
      // Act & Assert
      expect(await contarPrimos(1), equals(0));
      expect(await contarPrimos(2), equals(1));
    });

    test('procesarEnIsolate suma mediante paso de mensajes', () async {
      // Act
      final suma = await procesarEnIsolate(<int>[1, 2, 3, 4]);

      // Assert
      expect(suma, equals(10));
    });

    test('procesarEnIsolate maneja listas vacías', () async {
      // Act
      final suma = await procesarEnIsolate(<int>[]);

      // Assert
      expect(suma, equals(0));
    });
  });
}
