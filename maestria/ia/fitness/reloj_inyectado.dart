import 'fitness_comun.dart';

void main(List<String> argumentos) {
  final String codigo = leerCodigo(argumentos, rutaLimpia);
  final ResultadoFitness resultado =
      ResultadoFitness('Regla: reloj recibido por parámetro');
  final bool relojOculto = RegExp(r'DateTime\s*\.\s*now\s*\(').hasMatch(codigo);
  resultado.comprobar(
    'reloj oculto: hora del sistema en el dominio',
    !relojOculto,
  );
  resultado.terminar();
}
