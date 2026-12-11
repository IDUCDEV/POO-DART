import 'package:dart_poo_lab/practicas/solucion_14_igualdad_inmutabilidad.dart';

void main() {
  final a = Dinero.desde(15.0, 'USD');
  final b = Dinero.desde(15.0, 'USD');

  print('igualdad estructural: ${a == b}');
  print('es la misma instancia: ${identical(a, b)}');
  print('mismo hash: ${a.hashCode == b.hashCode}');
  print('suma: ${a + Dinero.desde(5, 'USD')}');

  final unicos = <Dinero>{a, b};
  print('elementos tras deduplicar: ${unicos.length}');

  final ordenados = <Dinero>[Dinero.desde(20, 'USD'), Dinero.desde(5, 'USD')]
    ..sort();
  print('ordenados: $ordenados');

  final direccion = Direccion(
    calle: 'Av. Siempre Viva',
    ciudad: 'Springfield',
    etiquetas: <String>['casa'],
  );
  final copia = direccion.copyWith(ciudad: 'Shelbyville');
  print('original: ${direccion.ciudad} / copia: ${copia.ciudad}');
}
