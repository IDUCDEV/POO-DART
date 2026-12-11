extension type UserId(String value) {
  factory UserId.parse(String raw) {
    final limpio = raw.trim();
    if (limpio.isEmpty) {
      throw ArgumentError.value(
        raw,
        'raw',
        'El identificador no puede estar vacío',
      );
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
