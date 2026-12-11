import 'dart:math';

abstract class Figura {
  final String nombre;

  Figura(this.nombre);

  double area(); // contrato comun

  void describir() {
    print('$nombre -> area: ${area().toStringAsFixed(2)}');
  }
}

class Circulo extends Figura {
  final double radio;

  Circulo(this.radio) : super('Circulo');

  @override
  double area() => pi * radio * radio;
}

class Rectangulo extends Figura {
  final double base;
  final double altura;

  Rectangulo(this.base, this.altura) : super('Rectangulo');

  @override
  double area() => base * altura;
}

class Triangulo extends Figura {
  final double base;
  final double altura;

  Triangulo(this.base, this.altura) : super('Triangulo');

  @override
  double area() => (base * altura) / 2;
}

void main() {
  // Polimorfismo: una sola lista del tipo base contiene objetos distintos
  final List<Figura> figuras = [
    Circulo(3),
    Rectangulo(4, 5),
    Triangulo(6, 2),
  ];

  for (final figura in figuras) {
    figura.describir(); // misma llamada, comportamiento especifico
  }

  final total = figuras.fold<double>(0, (acc, f) => acc + f.area());
  print('Area total: ${total.toStringAsFixed(2)}');
}
