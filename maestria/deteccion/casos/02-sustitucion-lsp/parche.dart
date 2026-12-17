// Parche editable del caso 02. Conserva la interfaz pública.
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
