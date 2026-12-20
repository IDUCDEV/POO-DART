// Reto 07 - Clases abstractas avanzadas y sealed
// Escribe aquí tu solución. Ejecútala con:
// dart run practicas/07-clases-abstractas-sealed/reto.dart
import 'dart:math' as math;

// 1) Clase abstracta Figura con nombre y area()
abstract class Figura {
  String nombre;
  Figura(this.nombre);

  double area();
}

// 3) Interfaz implícita Dibujable
class Dibujable {
  String dibujar() {
    return "Esto es un dibujo por defecto";
  }
}

// 2) Rectangulo y Circulo
class Rectangulo extends Figura implements Dibujable {
  double base;
  double altura;
  Rectangulo({required this.base, required this.altura}) : super("Rectangulo");

  @override
  double area() => base * altura;

  @override
  String dibujar() => "Estamos dibujando un Rectangulo";
}

class Circulo extends Figura {
  // atributos
  double radio;
  Circulo({required this.radio}) : super("Circulo");

  @override
  double area() => math.pi * radio * radio;
}

// 4) Resultado sealed (éxito / error)
sealed class ResultadoCalculo {
  const ResultadoCalculo();
}

class CalculoOk extends ResultadoCalculo {
  final String figura;
  final double valor;
  const CalculoOk(this.figura, this.valor);
}

class CalculoError extends ResultadoCalculo {
  final String mensaje;
  const CalculoError(this.mensaje);
}

// 5) Funciones pedidas
ResultadoCalculo calcularAreaSegura(Figura? figura) {
  if (figura == null) {
    return const CalculoError('No se recibió una figura');
  }
  final valor = figura.area();
  if (valor.isNaN || valor < 0) {
    return CalculoError('Área inválida para ${figura.nombre}');
  }
  return CalculoOk(figura.nombre, valor);
}

String describirResultado(ResultadoCalculo resultado) => switch (resultado) {
      CalculoOk(figura: final f, valor: final v) =>
        'Área de $f: ${v.toStringAsFixed(2)}',
      CalculoError(mensaje: final m) => 'Error: $m',
    };

void main() {
  final figuras = <Figura>[
    Rectangulo(base: 4, altura: 3),
    Circulo(radio: 2.0),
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
