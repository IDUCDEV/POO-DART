import 'dart:isolate';

int contarPrimosSync(int limite) {
  var total = 0;
  for (var n = 2; n <= limite; n++) {
    if (esPrimo(n)) total++;
  }
  return total;
}

bool esPrimo(int n) {
  if (n < 2) return false;
  for (var i = 2; i * i <= n; i++) {
    if (n % i == 0) return false;
  }
  return true;
}

Future<int> contarPrimosEnIsolate(int limite) =>
    Isolate.run(() => contarPrimosSync(limite));

Future<int> sumarEnIsolate(List<int> valores) async {
  final receptor = ReceivePort();
  await Isolate.spawn(_sumar, <Object>[receptor.sendPort, valores]);
  final resultado = await receptor.first;
  receptor.close();
  return resultado as int;
}

void _sumar(List<Object> mensaje) {
  final puerto = mensaje[0] as SendPort;
  final valores = mensaje[1] as List<int>;
  puerto.send(valores.fold<int>(0, (acumulado, valor) => acumulado + valor));
}

Future<void> main() async {
  final total = await contarPrimosEnIsolate(1000);
  print('primos <= 1000: $total');

  final suma = await sumarEnIsolate(<int>[1, 2, 3, 4, 5]);
  print('suma en isolate: $suma');
}
