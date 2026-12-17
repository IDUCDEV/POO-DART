// Muestra de dominio que cumple las cuatro reglas de los fitness tests.

sealed class Estado {}

class Pendiente extends Estado {}

class Aprobada extends Estado {}

class Rechazada extends Estado {}

class Dinero {
  final int centavos;

  const Dinero._(this.centavos);

  factory Dinero.desde(int centavos) {
    if (centavos < 0) {
      throw ArgumentError.value(centavos, 'centavos');
    }
    return Dinero._(centavos);
  }
}

String etiqueta(Estado estado) => switch (estado) {
  Pendiente() => 'pendiente',
  Aprobada() => 'aprobada',
  Rechazada() => 'rechazada',
};

// El reloj llega por parámetro: la regla no consulta la hora del sistema.
String vigencia(DateTime alta, DateTime consulta) =>
    consulta.difference(alta).inDays <= 30 ? 'Vigente' : 'Vencida';
