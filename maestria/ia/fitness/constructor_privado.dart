import 'fitness_comun.dart';

void main(List<String> argumentos) {
  final String codigo = leerCodigo(argumentos, rutaLimpia);
  final ResultadoFitness resultado =
      ResultadoFitness('Regla: value object con constructor privado y factory');
  resultado.comprobar(
    'constructor privado',
    RegExp(r'\b\w+\._\s*\(').hasMatch(codigo),
  );
  resultado.comprobar(
    'factory de validación',
    RegExp(r'\bfactory\s+\w+(?:\.\w+)?\s*\(').hasMatch(codigo),
  );
  resultado.terminar();
}
