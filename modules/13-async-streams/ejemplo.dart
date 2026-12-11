Future<String> obtenerUsuario(int id) async {
  await Future<void>.delayed(const Duration(milliseconds: 20));
  if (id <= 0) throw ArgumentError('id inválido');
  return 'Usuario#$id';
}

Stream<int> contador(int hasta) async* {
  for (var i = 1; i <= hasta; i++) {
    await Future<void>.delayed(const Duration(milliseconds: 10));
    yield i;
  }
}

Future<void> main() async {
  try {
    final usuario = await obtenerUsuario(1);
    print('Resultado: $usuario');
  } catch (e) {
    print('Error: $e');
  }

  await for (final valor in contador(3)) {
    print('Tick: $valor');
  }
}
