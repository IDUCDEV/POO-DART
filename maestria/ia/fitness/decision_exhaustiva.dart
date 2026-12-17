import 'fitness_comun.dart';

void main(List<String> argumentos) {
  final String codigo = leerCodigo(argumentos, rutaLimpia);
  final ResultadoFitness resultado =
      ResultadoFitness('Regla: decisión exhaustiva sobre tipo sellado');
  final RegExpMatch? sellado =
      RegExp(r'\bsealed\s+class\s+(\w+)').firstMatch(codigo);
  if (sellado == null) {
    resultado.comprobar('falta el tipo sellado declarado', false);
    resultado.terminar();
  }

  final String nombre = sellado!.group(1)!;
  final Set<String> variantes = <String>{};
  final RegExp subclase = RegExp(
    r'^\s*(?:final\s+)?class\s+(\w+)\s+(?:extends|implements)\s+' +
        RegExp.escape(nombre),
    multiLine: true,
  );
  for (final RegExpMatch coincidencia in subclase.allMatches(codigo)) {
    variantes.add(coincidencia.group(1)!);
  }
  resultado.comprobar('variantes del tipo sellado declaradas', variantes.isNotEmpty);
  resultado.comprobar('decisión con patrón switch', RegExp(r'\bswitch\s*\(').hasMatch(codigo));
  for (final String variante in variantes) {
    resultado.comprobar(
      'variante $variante cubierta por la decisión',
      RegExp('\\b${RegExp.escape(variante)}\\s*\\(').hasMatch(codigo),
    );
  }
  resultado.terminar();
}
