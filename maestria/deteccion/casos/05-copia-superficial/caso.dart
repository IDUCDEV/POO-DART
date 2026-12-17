// Caso 05 — lee el código y decide qué defecto presenta.
// Identificadores posibles: EQ-01, LSP-01, RELOJ-01, STREAM-01,
// COPIA-01, CTOR-01, CAPA-01, NULL-01.

class Etiqueta {
  Etiqueta(this.texto, this.metadatos);

  final String texto;
  final List<String> metadatos;

  Etiqueta copyWith({String? texto, List<String>? metadatos}) => Etiqueta(
        texto ?? this.texto,
        metadatos ?? this.metadatos,
      );
}

void main() {
  final Etiqueta original = Etiqueta('a', <String>['x']);
  final Etiqueta copia = original.copyWith(texto: 'b');
  copia.metadatos.add('y');
  print('metadatos del original: ${original.metadatos}');
  print('esperado: [x]');
}
