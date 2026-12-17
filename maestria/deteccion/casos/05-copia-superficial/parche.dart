// Parche editable del caso 05. Conserva la interfaz pública.
class Etiqueta {
  Etiqueta(this.texto, this.metadatos);

  final String texto;
  final List<String> metadatos;

  Etiqueta copyWith({String? texto, List<String>? metadatos}) => Etiqueta(
        texto ?? this.texto,
        metadatos ?? this.metadatos,
      );
}
