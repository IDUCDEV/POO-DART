// Reto 05 - Abstracción e interfaces
// Escribe aquí tu solución. Ejecútala con:
// dart run practicas/05-abstraccion-interfaces/reto.dart

abstract class Almacenable {
  void guardar(String dato);
  String leer();
}

class ArchivoMemoria implements Almacenable {
  // TODO: almacenamiento en memoria

  @override
  void guardar(String dato) {
    // TODO
    throw UnimplementedError();
  }

  @override
  String leer() {
    // TODO
    throw UnimplementedError();
  }
}

class ArchivoTextoSimulado implements Almacenable {
  // TODO: simulación de archivo de texto

  @override
  void guardar(String dato) {
    // TODO
    throw UnimplementedError();
  }

  @override
  String leer() {
    // TODO
    throw UnimplementedError();
  }
}

void usarAlmacen(Almacenable almacen, String dato) {
  // TODO: usa el contrato sin conocer la implementación concreta
  throw UnimplementedError();
}

void main() {
  // TODO: demuestra el intercambio de implementaciones
}
