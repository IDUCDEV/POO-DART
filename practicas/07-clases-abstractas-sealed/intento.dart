// Reto 07 - Clases abstractas avanzadas y sealed
// Escribe aquí tu solución. Ejecútala con:
// dart run practicas/07-clases-abstractas-sealed/intento.dart

import 'dart:math' as math;

// 1) Clase abstracta Figura con nombre y area()
abstract class Figura {
  // TODO
}

// 3) Interfaz implícita Dibujable
class Dibujable {
  dibujar() {}
  // TODO: String dibujar()
}

// 2) Rectangulo y Circulo
class Rectangulo extends Figura implements Dibujable {
  // TODO
  @override
  double area() => throw UnimplementedError();

  @override
  String dibujar() => throw UnimplementedError();
}

class Circulo extends Figura {
  // TODO
  @override
  double area() => throw UnimplementedError();
}

// 4) Resultado sealed (éxito / error)
sealed class ResultadoCalculo {
  const ResultadoCalculo();
}

class CalculoOk extends ResultadoCalculo {
  // TODO: figura, valor
  const CalculoOk();
}

class CalculoError extends ResultadoCalculo {
  // TODO: mensaje
  const CalculoError();
}

// 5) Funciones pedidas
ResultadoCalculo calcularAreaSegura(Figura? figura) {
  // TODO
  throw UnimplementedError();
}

String describirResultado(ResultadoCalculo resultado) {
  // TODO: usar switch exhaustivo sobre ResultadoCalculo
  throw UnimplementedError();
}

void main() {
  final figuras = <Figura>[
    Rectangulo(/* base: 4, altura: 3 */),
    Circulo(/* radio: 2 */),
  ];

  for (final figura in figuras) {
    final resultado = calcularAreaSegura(figura);
    print(describirResultado(resultado));
    if (figura is Dibujable) {
      print('Dibujo: ${(figura as Dibujable).dibujar()}');
    }
  }

  print(describirResultado(calcularAreaSegura(null)));
}
