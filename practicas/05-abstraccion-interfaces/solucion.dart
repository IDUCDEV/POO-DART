// Reto 05 - Abstraccion e interfaces
// Completa la solucion segun practicas/05-abstraccion-interfaces/reto.md

abstract class Almacenable {
  void guardar(String dato);
  String leer();
}

class ArchivoMemoria implements Almacenable {
  // TODO: estado interno

  @override
  void guardar(String dato) {
    // TODO
  }

  @override
  String leer() {
    // TODO
    return '';
  }
}

class ArchivoTextoSimulado implements Almacenable {
  // TODO: estado interno

  @override
  void guardar(String dato) {
    // TODO
  }

  @override
  String leer() {
    // TODO
    return '';
  }
}

void procesar(Almacenable almacenable) {
  // TODO: usa el contrato sin depender de la clase concreta
}

void main() {
  // TODO: demuestra intercambio de implementaciones
  print('Reto 05: implementa tu solucion en este archivo.');
}
