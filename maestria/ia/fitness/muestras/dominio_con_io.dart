// Muestra que infringe las cuatro reglas; sirve para probar los fitness tests.

import 'dart:convert';
import 'dart:io';

sealed class Estado {}

class Pendiente extends Estado {}

class Aprobada extends Estado {}

class Rechazada extends Estado {}

class Dinero {
  final int centavos;

  Dinero(this.centavos);
}

String revisar(Estado estado) {
  if (estado is Pendiente) {
    return 'pendiente';
  }
  if (estado is Aprobada) {
    return 'aprobada';
  }
  return 'sin criterio';
}

String momento() => DateTime.now().toIso8601String();

String contexto() =>
    '${Platform.pathSeparator}${jsonEncode(<String, int>{'n': 1})}';
