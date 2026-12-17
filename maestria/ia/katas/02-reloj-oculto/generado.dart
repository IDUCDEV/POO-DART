import 'dart:io';

final DateTime alta = DateTime(2020, 1, 1);
final DateTime consulta = DateTime(2020, 1, 10);

String vigencia(DateTime fecha) {
  final int dias = DateTime.now().difference(fecha).inDays;
  return dias <= 30 ? 'Vigente' : 'Vencida';
}

void main() {
  final String resultado = vigencia(consulta);
  stdout.writeln('alta: ${alta.toIso8601String()}');
  stdout.writeln('fecha recibida: ${consulta.toIso8601String()}');
  stdout.writeln('resultado: $resultado');
  stdout.writeln(
    resultado == 'Vigente' ? 'Correcto' : 'Incorrecto: esperaba Vigente',
  );
}
