class EntradaInvalidaException implements Exception {
  final String campo;
  final String mensaje;

  EntradaInvalidaException(this.campo, this.mensaje);

  @override
  String toString() => 'EntradaInvalidaException($campo): $mensaje';
}

int parsearEdad(String? valor) {
  final texto = valor?.trim();
  if (texto == null || texto.isEmpty) {
    throw EntradaInvalidaException('edad', 'es obligatoria');
  }
  final edad = int.tryParse(texto);
  if (edad == null) {
    throw EntradaInvalidaException('edad', 'debe ser numérica');
  }
  if (edad < 0) {
    throw EntradaInvalidaException('edad', 'no puede ser negativa');
  }
  return edad;
}

String normalizarAlias(String? alias) {
  final normalizado = alias?.trim();
  if (normalizado == null || normalizado.isEmpty) {
    return 'invitado';
  }
  return normalizado.toLowerCase();
}

class UsuarioSeguro {
  final String nombre;
  final int edad;
  final String alias;
  late final String resumen;

  UsuarioSeguro({required this.nombre, required this.edad, required this.alias}) {
    resumen = '$alias($edad)';
  }
}

UsuarioSeguro crearUsuarioSeguro({
  required String? nombre,
  required String? edadTexto,
  String? alias,
}) {
  final nombreNormalizado = nombre?.trim();
  if (nombreNormalizado == null || nombreNormalizado.isEmpty) {
    throw EntradaInvalidaException('nombre', 'es obligatorio');
  }

  return UsuarioSeguro(
    nombre: nombreNormalizado,
    edad: parsearEdad(edadTexto),
    alias: normalizarAlias(alias),
  );
}
