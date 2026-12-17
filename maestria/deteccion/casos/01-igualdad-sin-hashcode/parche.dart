// Parche editable del caso 01. Conserva la interfaz pública.
class Moneda {
  const Moneda(this.codigo, this.decimales);

  final String codigo;
  final int decimales;

  @override
  // ignore: hash_and_equals
  bool operator ==(Object other) =>
      other is Moneda &&
      other.codigo == codigo &&
      other.decimales == decimales;

  @override
  String toString() => '$codigo/$decimales';
}
