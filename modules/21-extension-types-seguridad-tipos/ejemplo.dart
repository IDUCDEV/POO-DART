extension type UserId(String value) {
  factory UserId.parse(String raw) {
    final limpio = raw.trim();
    if (limpio.isEmpty) {
      throw ArgumentError.value(raw, 'raw', 'El identificador no puede estar vacío');
    }
    return UserId(limpio);
  }

  bool get esNumerico => int.tryParse(value) != null;
}

extension type Email(String value) {
  factory Email.parse(String raw) {
    final limpio = raw.trim().toLowerCase();
    final partes = limpio.split('@');
    if (partes.length != 2 || partes.first.isEmpty || !partes.last.contains('.')) {
      throw ArgumentError.value(raw, 'raw', 'Correo electrónico inválido');
    }
    return Email(limpio);
  }

  String get dominio => value.split('@').last;
}

String describirUsuario(UserId id) => 'usuario ${id.value}';

void main() {
  final id = UserId.parse('  42  ');
  final email = Email.parse('  Ana@Example.COM ');

  print('id: ${id.value} (numérico: ${id.esNumerico})');
  print('email normalizado: ${email.value} (dominio: ${email.dominio})');
  print(describirUsuario(id));

  // El compilador impediría pasar un Email a describirUsuario porque los
  // extension types no son intercambiables aunque ambos envuelvan String.
  // describirUsuario(email); // Error en compilación

  try {
    Email.parse('sin-arroba');
  } on ArgumentError catch (error) {
    print('Error esperado: ${error.message}');
  }
}
