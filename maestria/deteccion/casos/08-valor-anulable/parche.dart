// Parche editable del caso 08. Conserva la interfaz pública.
class Perfil {
  Perfil(this.apodo);

  final String? apodo;

  String mostrar() => apodo!.toUpperCase();
}
