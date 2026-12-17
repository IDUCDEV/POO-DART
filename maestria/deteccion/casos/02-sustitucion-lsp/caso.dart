// Caso 02 — lee el código y decide qué defecto presenta.
// Identificadores posibles: EQ-01, LSP-01, RELOJ-01, STREAM-01,
// COPIA-01, CTOR-01, CAPA-01, NULL-01.

class Figura {
  Figura(this.base, this.altura);

  num base;
  num altura;

  num get area => base * altura;
}

class Rectangulo extends Figura {
  Rectangulo(super.base, super.altura);
}

class Cuadrado extends Figura {
  Cuadrado(num lado) : super(lado, lado);

  @override
  set base(num valor) {
    super.base = valor;
    super.altura = valor;
  }

  @override
  set altura(num valor) {
    super.base = valor;
    super.altura = valor;
  }
}

void main() {
  final Figura figura = Cuadrado(2);
  figura.base = 6;
  figura.altura = 2;
  print('base=${figura.base}, altura=${figura.altura}, area=${figura.area}');
  print('area según el contrato de Figura: 12');
}
