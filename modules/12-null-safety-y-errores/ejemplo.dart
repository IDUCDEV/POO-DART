class ArgumentoInvalidoException implements Exception {
  final String mensaje;
  ArgumentoInvalidoException(this.mensaje);
  @override
  String toString() => 'ArgumentoInvalidoException: $mensaje';
}

class PerfilUsuario {
  final String nombre;
  final int edad;
  final String? bio;

  PerfilUsuario({required this.nombre, required this.edad, this.bio});
}

PerfilUsuario crearPerfil({required String? nombre, required String? edadTexto, String? bio}) {
  if (nombre == null || nombre.trim().isEmpty) {
    throw ArgumentoInvalidoException('El nombre es obligatorio');
  }
  final edad = int.tryParse(edadTexto ?? '');
  if (edad == null || edad < 0) {
    throw ArgumentoInvalidoException('Edad inválida');
  }
  return PerfilUsuario(nombre: nombre.trim(), edad: edad, bio: bio?.trim());
}

void main() {
  try {
    final perfil = crearPerfil(nombre: ' Ana ', edadTexto: '20', bio: '  Dart lover  ');
    print('Perfil: ${perfil.nombre} (${perfil.edad})');
    print('Bio: ${perfil.bio?.toUpperCase() ?? 'SIN BIO'}');
  } on ArgumentoInvalidoException catch (e) {
    print(e);
  }
}
