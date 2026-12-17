// Solución de referencia del caso 08. No se importa desde el caso ni el verificador.
class Perfil {
  Perfil(this.apodo);

  final String? apodo;

  String mostrar() => apodo?.toUpperCase() ?? '(sin apodo)';
}
