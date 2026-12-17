// Caso 04 — lee el código y decide qué defecto presenta.
// Identificadores posibles: EQ-01, LSP-01, RELOJ-01, STREAM-01,
// COPIA-01, CTOR-01, CAPA-01, NULL-01.

import 'dart:async';

class Monitor {
  StreamSubscription<int>? _suscripcion;

  void iniciar(Stream<int> fuente) {
    _suscripcion = fuente.listen((int _) {});
  }

  void detener() {
    // La suscripción permanece abierta.
  }

  bool get activo => _suscripcion != null;
}

void main() {
  final StreamController<int> controlador = StreamController<int>.broadcast();
  final Monitor monitor = Monitor();
  monitor.iniciar(controlador.stream);
  monitor.detener();
  print('la fuente sigue con suscriptores: ${controlador.hasListener}');
  print('esperado: false');
}
