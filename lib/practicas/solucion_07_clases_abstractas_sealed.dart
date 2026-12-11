import 'dart:math' as math;

abstract class Figura {
  final String nombre;

  const Figura(this.nombre);

  double area();
}

class Dibujable {
  String dibujar() => '[dibujo]';
}

class Rectangulo extends Figura implements Dibujable {
  final double base;
  final double altura;

  const Rectangulo({required this.base, required this.altura}) : super('Rectángulo');

  @override
  double area() => base * altura;

  @override
  String dibujar() => 'Rectángulo(${base}x$altura)';
}

class Circulo extends Figura {
  final double radio;

  const Circulo({required this.radio}) : super('Círculo');

  @override
  double area() => math.pi * radio * radio;
}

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
