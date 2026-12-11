import 'package:dart_poo_lab/practicas/solucion_15_operadores_callable.dart';

void main() {
  final mitad = Fraccion(2, 4);
  final tercio = Fraccion(1, 3);

  print('normalizada: $mitad');
  print('suma: ${mitad + tercio}');
  print('resta: ${Fraccion(3, 4) - Fraccion(1, 4)}');
  print('producto: ${Fraccion(3, 4) * Fraccion(2, 3)}');
  print('mitad < tercio: ${mitad < tercio}');
  print('partes: [${mitad[0]}, ${mitad[1]}]');
  print('decimal: ${mitad()}');
}
