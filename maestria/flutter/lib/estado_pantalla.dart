import 'dominio.dart';

/// Estados observables de la pantalla. La interfaz decide sobre el tipo.
sealed class EstadoPantalla {
  const EstadoPantalla();

  String get etiqueta;
}

final class Cargando extends EstadoPantalla {
  const Cargando();

  @override
  String get etiqueta => 'Cargando...';
}

final class ConDatos extends EstadoPantalla {
  const ConDatos(this.resumen);

  final Resumen resumen;

  @override
  String get etiqueta => 'Resumen: ${resumen.total} gastos';
}

final class ConError extends EstadoPantalla {
  const ConError(this.mensaje);

  final String mensaje;

  @override
  String get etiqueta => mensaje;
}
