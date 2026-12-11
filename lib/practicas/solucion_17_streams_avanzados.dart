import 'dart:async';

class Buscador {
  final List<String> _catalogo;

  const Buscador(this._catalogo);

  Stream<String> buscar(String consulta) async* {
    final termino = consulta.trim().toLowerCase();
    if (termino.isEmpty) {
      throw ArgumentError.value(consulta, 'consulta', 'No puede estar vacía');
    }
    for (final item in _catalogo) {
      if (item.toLowerCase().contains(termino)) {
        yield item;
      }
    }
  }

  Stream<List<String>> resultadosPorLote(String consulta, {int tamano = 2}) async* {
    if (tamano <= 0) {
      throw ArgumentError.value(tamano, 'tamano', 'Debe ser mayor que cero');
    }
    final lote = <String>[];
    await for (final item in buscar(consulta)) {
      lote.add(item);
      if (lote.length == tamano) {
        yield List<String>.unmodifiable(lote);
        lote.clear();
      }
    }
    if (lote.isNotEmpty) {
      yield List<String>.unmodifiable(lote);
    }
  }
}

Future<List<T>> cargarTodo<T>(Iterable<Future<T>> tareas) => Future.wait<T>(tareas);

Stream<int> duplicar(Stream<int> origen) => origen.map((valor) => valor * 2);

Stream<int> expandirPares(Stream<int> origen) =>
    origen.expand((valor) => <int>[valor, valor]);

Stream<int> recuperarConMenosUno(Stream<int> origen) => origen.transform(
      StreamTransformer<int, int>.fromHandlers(
        handleData: (dato, sink) => sink.add(dato),
        handleError: (error, stackTrace, sink) => sink.add(-1),
        handleDone: (sink) => sink.close(),
      ),
    );

Future<String> primerEvento(Stream<String> eventos) {
  final completer = Completer<String>();
  late final StreamSubscription<String> suscripcion;
  suscripcion = eventos.listen(
    (evento) {
      if (!completer.isCompleted) {
        completer.complete(evento);
      }
      unawaited(suscripcion.cancel());
    },
    onError: (Object error, StackTrace stackTrace) {
      if (!completer.isCompleted) {
        completer.completeError(error, stackTrace);
      }
      unawaited(suscripcion.cancel());
    },
    onDone: () {
      if (!completer.isCompleted) {
        completer.completeError(StateError('El stream terminó sin eventos'));
      }
    },
  );
  return completer.future;
}

Stream<int> enterosConError() async* {
  yield 1;
  yield 2;
  throw StateError('fallo simulado');
}

Future<int> cargarConTimeout(Future<int> tarea, Duration limite) =>
    tarea.timeout(limite);
