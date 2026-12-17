/// Resultado de dominio: éxito con valor o fallo con mensaje.
sealed class Resultado<T> {
  const Resultado();
}

final class Exito<T> extends Resultado<T> {
  const Exito(this.valor);

  final T valor;
}

final class Fallo<T> extends Resultado<T> {
  const Fallo(this.mensaje);

  final String mensaje;
}

/// Datos que la pantalla debe mostrar cuando el repositorio responde.
class Resumen {
  const Resumen(this.total);

  final int total;
}

/// Puerto que la interfaz recibe desde fuera; no conoce Flutter.
abstract interface class RepositorioResumen {
  Future<Resultado<Resumen>> obtener();
}

/// Implementación determinista con datos.
class RepositorioResumenFijo implements RepositorioResumen {
  const RepositorioResumenFijo(this.total);

  final int total;

  @override
  Future<Resultado<Resumen>> obtener() async => Exito<Resumen>(Resumen(total));
}

/// Implementación determinista con un fallo de mensaje concreto.
class RepositorioResumenConFallo implements RepositorioResumen {
  const RepositorioResumenConFallo(this.mensaje);

  final String mensaje;

  @override
  Future<Resultado<Resumen>> obtener() async => Fallo<Resumen>(mensaje);
}
