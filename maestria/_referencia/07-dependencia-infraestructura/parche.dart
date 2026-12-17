// Solución de referencia del caso 07. No se importa desde el caso ni el verificador.
class Tarifa {
  Tarifa(this.porcentaje);

  final double porcentaje;

  double aplicar(double total) => total * (1 + porcentaje);
}
