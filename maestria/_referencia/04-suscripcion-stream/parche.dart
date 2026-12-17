// Solución de referencia del caso 04. No se importa desde el caso ni el verificador.
import 'dart:async';

class Monitor {
  StreamSubscription<int>? _suscripcion;

  void iniciar(Stream<int> fuente) {
    _suscripcion = fuente.listen((int _) {});
  }

  void detener() {
    _suscripcion?.cancel();
    _suscripcion = null;
  }

  bool get activo => _suscripcion != null;
}
