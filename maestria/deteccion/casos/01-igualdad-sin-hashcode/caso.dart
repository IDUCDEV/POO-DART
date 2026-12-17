// Caso 01 — lee el código y decide qué defecto presenta.
// Identificadores posibles: EQ-01, LSP-01, RELOJ-01, STREAM-01,
// COPIA-01, CTOR-01, CAPA-01, NULL-01.

class Moneda {
  const Moneda(this.codigo, this.decimales);

  final String codigo;
  final int decimales;

  @override
  // ignore: hash_and_equals
  bool operator ==(Object other) =>
      other is Moneda &&
      other.codigo == codigo &&
      other.decimales == decimales;

  @override
  String toString() => '$codigo/$decimales';
}

void main() {
  final Moneda a = Moneda('USD', 2);
  final Moneda b = Moneda('USD', 2);
  final Set<Moneda> conjunto = <Moneda>{a, b};
  print('a == b: ${a == b}');
  print('elementos en el conjunto: ${conjunto.length} (esperado: 1)');
}
