// Caso 07 — lee el código y decide qué defecto presenta.
// Identificadores posibles: EQ-01, LSP-01, RELOJ-01, STREAM-01,
// COPIA-01, CTOR-01, CAPA-01, NULL-01.

import 'dart:io';

class Tarifa {
  Tarifa(this.porcentaje);

  final double porcentaje;

  double aplicar(double total) => total * (1 + porcentaje);

  double aplicarDesdeArchivo(double total) =>
      total * (1 + double.parse(File('tarifa.txt').readAsStringSync()));
}

void main() {
  final Tarifa tarifa = Tarifa(0.1);
  print('total con tarifa inyectada: ${tarifa.aplicar(100)}');
  print('la clase también lee tarifa.txt desde el dominio');
}
