// Solución de referencia del caso 05. No se importa desde el caso ni el verificador.
class Etiqueta {
  Etiqueta(this.texto, this.metadatos);

  final String texto;
  final List<String> metadatos;

  Etiqueta copyWith({String? texto, List<String>? metadatos}) => Etiqueta(
        texto ?? this.texto,
        List<String>.of(metadatos ?? this.metadatos),
      );
}
