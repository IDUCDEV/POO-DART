import 'dart:async';

Stream<int> conError() async* {
  yield 1;
  throw StateError('fallo simulado');
}

Future<void> main() async {
  final controlador = StreamController<int>.broadcast();
  final suscripcionA = controlador.stream.listen((valor) => print('A: $valor'));
  final suscripcionB = controlador.stream.listen((valor) => print('B: $valor'));

  controlador.add(1);
  controlador.add(2);
  await Future<void>.delayed(const Duration(milliseconds: 10));
  await suscripcionA.cancel();
  await suscripcionB.cancel();
  await controlador.close();

  final resultados = await Future.wait(<Future<int>>[
    Future<int>.value(1),
    Future<int>.delayed(const Duration(milliseconds: 5), () => 2),
  ]);
  print('Future.wait: $resultados');

  final transformado = Stream<int>.fromIterable(<int>[1, 2, 3])
      .map((valor) => valor * 10)
      .where((valor) => valor > 10);
  print('pipeline: ${await transformado.toList()}');

  final recuperado = conError().transform(
    StreamTransformer<int, int>.fromHandlers(
      handleData: (dato, sink) => sink.add(dato),
      handleError: (error, stackTrace, sink) => sink.add(-1),
      handleDone: (sink) => sink.close(),
    ),
  );
  print('recuperado: ${await recuperado.toList()}');

  final completer = Completer<String>();
  Future<void>.microtask(() => completer.complete('listo'));
  print('Completer: ${await completer.future}');
}
