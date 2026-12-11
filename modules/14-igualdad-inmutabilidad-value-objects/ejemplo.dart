class Dinero implements Comparable<Dinero> {
  final int centavos;
  final String moneda;

  const Dinero(this.centavos, this.moneda);

  factory Dinero.desde(double cantidad, String moneda) =>
      Dinero((cantidad * 100).round(), moneda);

  Dinero operator +(Dinero otro) {
    if (otro.moneda != moneda) {
      throw ArgumentError('No se pueden sumar $moneda con ${otro.moneda}');
    }
    return Dinero(centavos + otro.centavos, moneda);
  }

  @override
  bool operator ==(Object other) =>
      other is Dinero && other.centavos == centavos && other.moneda == moneda;

  @override
  int get hashCode => Object.hash(centavos, moneda);

  @override
  int compareTo(Dinero otro) => centavos.compareTo(otro.centavos);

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
}

void main() {
  final a = Dinero.desde(15.0, 'USD');
  final b = Dinero.desde(15.0, 'USD');

  print('a == b: ${a == b}');
  print('identical(a, b): ${identical(a, b)}');
  print('hash iguales: ${a.hashCode == b.hashCode}');
  print('suma: ${a + Dinero.desde(5, 'USD')}');

  final unicos = <Dinero>{a, b};
  print('Set deduplica: ${unicos.length} elemento(s)');

  final precios = <Dinero>[Dinero.desde(20, 'USD'), Dinero.desde(5, 'USD')];
  precios.sort();
  print('ordenados: $precios');

  final direccion = Direccion(
    calle: 'Av. Siempre Viva',
    ciudad: 'Springfield',
    etiquetas: <String>['casa'],
  );
  final copia = direccion.copyWith(ciudad: 'Shelbyville');
  print('original: ${direccion.ciudad} / copia: ${copia.ciudad}');

  try {
    direccion.etiquetas.add('trabajo');
  } on UnsupportedError {
    print('La lista de etiquetas es inmutable');
  }
}
