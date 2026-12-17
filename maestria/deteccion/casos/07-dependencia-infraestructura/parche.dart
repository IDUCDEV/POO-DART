// Parche editable del caso 07. Conserva la interfaz pública.
import 'dart:io';

class Tarifa {
  Tarifa(this.porcentaje);

  final double porcentaje;

  double aplicar(double total) => total * (1 + porcentaje);

  double aplicarDesdeArchivo(double total) =>
      total * (1 + double.parse(File('tarifa.txt').readAsStringSync()));
}
