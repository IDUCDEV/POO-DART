class Fraccion implements Comparable<Fraccion> {
  final int numerador;
  final int denominador;

  Fraccion._(this.numerador, this.denominador);

  factory Fraccion(int numerador, int denominador) {
    if (denominador == 0) {
      throw ArgumentError.value(denominador, 'denominador', 'No puede ser cero');
    }
    final signo = denominador < 0 ? -1 : 1;
    final n = numerador * signo;
    final d = denominador * signo;
    final mcd = _mcd(n.abs(), d);
    return Fraccion._(n ~/ mcd, d ~/ mcd);
  }

  static int _mcd(int a, int b) {
    while (b != 0) {
      final resto = a % b;
      a = b;
      b = resto;
    }
    return a == 0 ? 1 : a;
  }

  Fraccion operator +(Fraccion otra) => Fraccion(
        numerador * otra.denominador + otra.numerador * denominador,
        denominador * otra.denominador,
      );

  Fraccion operator -(Fraccion otra) => Fraccion(
        numerador * otra.denominador - otra.numerador * denominador,
        denominador * otra.denominador,
      );

  Fraccion operator *(Fraccion otra) =>
      Fraccion(numerador * otra.numerador, denominador * otra.denominador);

  bool operator <(Fraccion otra) =>
      numerador * otra.denominador < otra.numerador * denominador;

  bool operator >(Fraccion otra) => otra < this;

  bool operator <=(Fraccion otra) => !(otra < this);

  bool operator >=(Fraccion otra) => !(this < otra);

  int operator [](int indice) => switch (indice) {
        0 => numerador,
        1 => denominador,
        _ => throw RangeError('Índice fuera de rango: $indice'),
      };

  double call() => numerador / denominador;

  @override
  int compareTo(Fraccion otra) =>
      (numerador * otra.denominador).compareTo(otra.numerador * denominador);

  @override
  bool operator ==(Object other) =>
      other is Fraccion &&
      other.numerador == numerador &&
      other.denominador == denominador;

  @override
  int get hashCode => Object.hash(numerador, denominador);

  @override
  String toString() => '$numerador/$denominador';
}

void main() {
  final mitad = Fraccion(2, 4);
  final tercio = Fraccion(1, 3);

  print('normalizada: $mitad');
  print('suma: ${mitad + tercio}');
  print('resta: ${Fraccion(3, 4) - Fraccion(1, 4)}');
  print('producto: ${Fraccion(3, 4) * Fraccion(2, 3)}');
  print('mitad < tercio: ${mitad < tercio}');
  print('numerador: ${mitad[0]}, denominador: ${mitad[1]}');
  print('como función: ${mitad()}');
}
