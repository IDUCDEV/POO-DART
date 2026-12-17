import 'fitness_comun.dart';

void main(List<String> argumentos) {
  final String codigo = leerCodigo(argumentos, rutaLimpia);
  final ResultadoFitness resultado =
      ResultadoFitness('Regla: dominio sin dependencias de entrada/salida');
  final RegExp prohibido = RegExp(
    r'''^\s*import\s+(['"])(dart:io|dart:convert)\1''',
    multiLine: true,
  );
  for (final RegExpMatch coincidencia in prohibido.allMatches(codigo)) {
    resultado.comprobar(
      'dependencia prohibida: ${coincidencia.group(2)}',
      false,
    );
  }
  resultado.terminar();
}
