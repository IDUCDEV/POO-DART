// Reto 05 - Abstraccion e interfaces
// Completa la solucion segun practicas/05-abstraccion-interfaces/reto.md

abstract class Almacenable {
  void guardar(String dato);
  String leer();
}

class ArchivoMemoria implements Almacenable {
  // estado interno
  String info;

  ArchivoMemoria([this.info = ""]);

  @override
  void guardar(String dato) {
    info += dato;
  }

  @override
  String leer() {
    return info;
  }
}

class ArchivoTextoSimulado implements Almacenable {
  // estado interno
  String info;
  ArchivoTextoSimulado([this.info = ""]);

  @override
  void guardar(String dato) {
    info += dato;
  }

  @override
  String leer() {
    return info;
  }
}

void procesar(Almacenable almacenable) {
  // usa el contrato sin depender de la clase concreta
  if (almacenable is ArchivoMemoria) {
    print("Es un archivo de memoria");
  } else {
    print("Es un archivo de texto simulado");
  }
}

void main() {
  // demuestra intercambio de implementaciones
  print('Reto 05: implementa tu solucion en este archivo.');

  final List<Almacenable> canales = [
    ArchivoMemoria("Es mi archivo"),
    ArchivoTextoSimulado("yo los bendigo"),
  ];

  for (var elemento in canales) {
    print(elemento.leer());
  }
}
