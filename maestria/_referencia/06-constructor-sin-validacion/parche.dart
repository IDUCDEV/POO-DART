// Solución de referencia del caso 06. No se importa desde el caso ni el verificador.
class Edad {
  Edad._(this.valor);

  final int valor;

  factory Edad(int valor) {
    if (valor < 0 || valor > 120) {
      throw ArgumentError.value(valor, 'valor', 'edad fuera de rango');
    }
    return Edad._(valor);
  }
}
