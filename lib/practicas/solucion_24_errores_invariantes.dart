sealed class Resultado<T> {
  const Resultado();
}

class Ok<T> extends Resultado<T> {
  final T valor;

  const Ok(this.valor);
}

class Fallo<T> extends Resultado<T> {
  final String mensaje;

  const Fallo(this.mensaje);
}

class Email {
  final String valor;

  const Email._(this.valor);

  static Resultado<Email> parse(String raw) {
    final normalizado = raw.trim().toLowerCase();
    final patron = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (!patron.hasMatch(normalizado)) {
      return const Fallo<Email>('El email no tiene un formato válido');
    }
    return Ok<Email>(Email._(normalizado));
  }

  @override
  bool operator ==(Object other) => other is Email && other.valor == valor;

  @override
  int get hashCode => valor.hashCode;

  @override
  String toString() => valor;
}

class Edad {
  final int valor;

  const Edad._(this.valor);

  static Resultado<Edad> parse(int raw) {
    if (raw < 0 || raw > 120) {
      return const Fallo<Edad>('La edad debe estar entre 0 y 120');
    }
    return Ok<Edad>(Edad._(raw));
  }

  @override
  String toString() => '$valor años';
}

class Usuario {
  final Email email;
  final Edad edad;

  const Usuario({required this.email, required this.edad});

  @override
  String toString() => 'Usuario($email, $edad)';
}

class RegistrarUsuario {
  Resultado<Usuario> registrar({required String email, required int edad}) {
    return switch (Email.parse(email)) {
      Fallo<Email>(:final mensaje) => Fallo<Usuario>(mensaje),
      Ok<Email>(valor: final correo) => switch (Edad.parse(edad)) {
          Fallo<Edad>(:final mensaje) => Fallo<Usuario>(mensaje),
          Ok<Edad>(valor: final anios) => Ok<Usuario>(
              Usuario(email: correo, edad: anios),
            ),
        },
    };
  }
}
