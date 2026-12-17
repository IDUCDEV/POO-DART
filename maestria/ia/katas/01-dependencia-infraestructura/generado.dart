import 'dart:io';

const int tarifaEsperada = 100;

class ReglaTarifa {
  int calcular() {
    final int valor = int.tryParse(Platform.environment['TARIFA'] ?? '') ?? 0;
    return valor;
  }
}

void main() {
  final int obtenido = ReglaTarifa().calcular();
  stdout.writeln('importe: $obtenido');
  stdout.writeln(
    obtenido == tarifaEsperada
        ? 'Correcto'
        : 'Incorrecto: esperaba $tarifaEsperada',
  );
}
