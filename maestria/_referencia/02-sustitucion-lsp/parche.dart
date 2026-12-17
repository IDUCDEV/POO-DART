// Solución de referencia del caso 02. No se importa desde el caso ni el verificador.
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
}
