import 'package:dart_poo_lab/practicas/solucion_24_errores_invariantes.dart'
    as base;

/// Reto 24 - Errores como valores e invariantes
///
/// Completa los TODO. Al terminar, ejecuta:
/// `dart run practicas/24-errores-como-valores-invariantes/verificar_reto.dart`
class Email {
  final String valor;

  const Email._(this.valor);

  static base.Resultado<Email> parse(String raw) {
    throw UnimplementedError('Normaliza, valida y devuelve Ok o Fallo');
  }

  @override
  String toString() => valor;
}

class Edad {
  final int valor;

  const Edad._(this.valor);

  static base.Resultado<Edad> parse(int raw) {
    throw UnimplementedError('Valida el rango 0..120');
  }

  @override
  String toString() => '$valor años';
}

class Usuario {
  final Email email;
  final Edad edad;

  const Usuario({required this.email, required this.edad});
}

class RegistroUsuario {
  base.Resultado<Usuario> registrar({
    required String email,
    required int edad,
  }) {
    throw UnimplementedError(
        'Compón Email.parse y Edad.parse sin usar as ni !');
  }
}
