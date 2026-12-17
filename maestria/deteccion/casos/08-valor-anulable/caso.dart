// Caso 08 — lee el código y decide qué defecto presenta.
// Identificadores posibles: EQ-01, LSP-01, RELOJ-01, STREAM-01,
// COPIA-01, CTOR-01, CAPA-01, NULL-01.

class Perfil {
  Perfil(this.apodo);

  final String? apodo;

  String mostrar() => apodo!.toUpperCase();
}

void main() {
  final Perfil perfil = Perfil(null);
  try {
    print(perfil.mostrar());
  } catch (error) {
    print('falló al mostrar un perfil sin apodo: ${error.runtimeType}');
  }
  print('esperado: (sin apodo)');
}
