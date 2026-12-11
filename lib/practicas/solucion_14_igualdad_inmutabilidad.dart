class Dinero implements Comparable<Dinero> {
  final int centavos;
  final String moneda;

  const Dinero(this.centavos, this.moneda)
      : assert(centavos >= 0, 'Los centavos no pueden ser negativos'),
        assert(moneda.length == 3, 'La moneda debe tener 3 letras');

  factory Dinero.desde(double cantidad, String moneda) {
    if (cantidad < 0) {
      throw ArgumentError.value(cantidad, 'cantidad', 'No puede ser negativa');
    }
    return Dinero((cantidad * 100).round(), moneda);
  }

  Dinero operator +(Dinero otro) {
    if (otro.moneda != moneda) {
      throw ArgumentError(
        'No se pueden sumar monedas distintas: $moneda y ${otro.moneda}',
      );
    }
    return Dinero(centavos + otro.centavos, moneda);
  }

  Dinero copyWith({int? centavos, String? moneda}) =>
      Dinero(centavos ?? this.centavos, moneda ?? this.moneda);

  @override
  bool operator ==(Object other) =>
      other is Dinero && other.centavos == centavos && other.moneda == moneda;

  @override
  int get hashCode => Object.hash(centavos, moneda);

  @override
  int compareTo(Dinero otro) {
    if (otro.moneda != moneda) {
      throw ArgumentError(
        'No se pueden comparar monedas distintas: $moneda y ${otro.moneda}',
      );
    }
    return centavos.compareTo(otro.centavos);
  }

  @override
  String toString() => '${(centavos / 100).toStringAsFixed(2)} $moneda';
}

class Direccion {
  final String calle;
  final String ciudad;
  final List<String> etiquetas;

  Direccion({
    required this.calle,
    required this.ciudad,
    List<String> etiquetas = const <String>[],
  }) : etiquetas = List<String>.unmodifiable(etiquetas);

  Direccion copyWith({
    String? calle,
    String? ciudad,
    List<String>? etiquetas,
  }) =>
      Direccion(
        calle: calle ?? this.calle,
        ciudad: ciudad ?? this.ciudad,
        etiquetas: etiquetas ?? this.etiquetas,
      );

  @override
  bool operator ==(Object other) =>
      other is Direccion &&
      other.calle == calle &&
      other.ciudad == ciudad &&
      _mismaLista(other.etiquetas, etiquetas);

  @override
  int get hashCode => Object.hash(calle, ciudad, Object.hashAll(etiquetas));

  @override
  String toString() => 'Direccion($calle, $ciudad, etiquetas: $etiquetas)';
}

bool _mismaLista(List<String> a, List<String> b) {
  if (a.length != b.length) return false;
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) return false;
  }
  return true;
}
