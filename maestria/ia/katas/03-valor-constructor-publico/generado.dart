import 'dart:io';

class Importe {
  final int centavos;

  Importe(this.centavos);

  @override
  String toString() => 'Importe($centavos)';
}

void main() {
  final Importe importe = Importe(-50);
  stdout.writeln('importe: $importe');
  stdout.writeln(
    importe.centavos >= 0
        ? 'Correcto'
        : 'Incorrecto: se aceptó un importe negativo',
  );
}
