import 'package:dart_poo_lab/practicas/solucion_17_streams_avanzados.dart';

Future<void> main() async {
  final buscador = Buscador(<String>['Dart', 'Flutter', 'Dart SDK']);

  print('resultados:');
  await for (final resultado in buscador.buscar('dart')) {
    print('- $resultado');
  }

  print('lotes: ${await buscador.resultadosPorLote('dart', tamano: 1).toList()}');

  final total = await cargarTodo(<Future<int>>[
    Future<int>.value(1),
    Future<int>.delayed(const Duration(milliseconds: 5), () => 2),
  ]);
  print('Future.wait: $total');

  print('duplicado: ${await duplicar(Stream<int>.fromIterable(<int>[1, 2, 3])).toList()}');
  print('expandido: ${await expandirPares(Stream<int>.fromIterable(<int>[1, 2])).toList()}');

  final primer = await primerEvento(Stream<String>.fromIterable(<String>['hola', 'mundo']));
  print('primer evento: $primer');
}
