import 'dart:isolate';

Future<int> contarPrimos(int limite) {
  if (limite < 2) {
    return Future<int>.value(0);
  }
  return Isolate.run(() => _contarPrimosSync(limite));
}

int _contarPrimosSync(int limite) {
  var total = 0;
  for (var n = 2; n <= limite; n++) {
    if (_esPrimo(n)) total++;
  }
  return total;
}

bool _esPrimo(int n) {
  if (n < 2) return false;
  for (var i = 2; i * i <= n; i++) {
    if (n % i == 0) return false;
  }
  return true;
}

Future<int> procesarEnIsolate(List<int> valores) async {
  final receptor = ReceivePort();
  await Isolate.spawn(_sumarEnIsolate, <Object>[receptor.sendPort, valores]);
  final Object? mensaje = await receptor.first;
  receptor.close();
  if (mensaje is! int) {
    throw StateError('Respuesta inesperada del isolate');
  }
  return mensaje;
}

void _sumarEnIsolate(List<Object> mensaje) {
  final puerto = mensaje[0] as SendPort;
  final valores = mensaje[1] as List<int>;
  puerto.send(valores.fold<int>(0, (acumulado, valor) => acumulado + valor));
}
