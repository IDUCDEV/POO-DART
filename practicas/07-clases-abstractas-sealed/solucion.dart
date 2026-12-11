import 'package:dart_poo_lab/practicas/solucion_07_clases_abstractas_sealed.dart';

void main() {
  final figuras = <Figura>[
    const Rectangulo(base: 4, altura: 3),
    const Circulo(radio: 2),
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
