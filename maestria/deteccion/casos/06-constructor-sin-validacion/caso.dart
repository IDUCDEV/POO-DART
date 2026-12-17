// Caso 06 — lee el código y decide qué defecto presenta.
// Identificadores posibles: EQ-01, LSP-01, RELOJ-01, STREAM-01,
// COPIA-01, CTOR-01, CAPA-01, NULL-01.

class Edad {
  Edad(this.valor);

  final int valor;
}

void main() {
  final Edad edad = Edad(-5);
  print('edad creada: ${edad.valor}');
  print('esperado: rechazar el valor');
}
