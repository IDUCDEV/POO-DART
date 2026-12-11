class EntradaNumeroInvalidaException implements Exception {
  final String mensaje;
  EntradaNumeroInvalidaException(this.mensaje);

  @override
  String toString() => 'EntradaNumeroInvalidaException: $mensaje';
}

Future<int> obtenerNumeroSeguro(String entrada) async {
  await Future<void>.delayed(const Duration(milliseconds: 5));
  final texto = entrada.trim();
  final numero = int.tryParse(texto);
  if (numero == null) {
    throw EntradaNumeroInvalidaException('"$entrada" no es un entero válido');
  }
  return numero;
}

Future<int> duplicarAsync(String entrada) async {
  final numero = await obtenerNumeroSeguro(entrada);
  return numero * 2;
}

Stream<int> cuentaRegresiva(int desde) async* {
  if (desde < 0) {
    throw ArgumentError.value(desde, 'desde', 'Debe ser >= 0');
  }
  for (var i = desde; i >= 0; i--) {
    await Future<void>.delayed(const Duration(milliseconds: 5));
    yield i;
  }
}

Future<List<int>> recolectarCuentaRegresiva(int desde) async {
  final resultado = <int>[];
  await for (final valor in cuentaRegresiva(desde)) {
    resultado.add(valor);
  }
  return resultado;
}
