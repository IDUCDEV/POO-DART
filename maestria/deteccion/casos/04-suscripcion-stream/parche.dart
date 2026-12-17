// Parche editable del caso 04. Conserva la interfaz pública.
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
