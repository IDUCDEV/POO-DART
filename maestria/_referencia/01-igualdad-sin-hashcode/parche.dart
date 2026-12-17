// Solución de referencia del caso 01. No se importa desde el caso ni el verificador.
class Moneda {
  const Moneda(this.codigo, this.decimales);

  final String codigo;
  final int decimales;

  @override
  bool operator ==(Object other) =>
      other is Moneda &&
      other.codigo == codigo &&
      other.decimales == decimales;

  @override
  int get hashCode => Object.hash(codigo, decimales);

  @override
  String toString() => '$codigo/$decimales';
}
