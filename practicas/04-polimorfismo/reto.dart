// Reto 04 - Polimorfismo
// Escribe aquí tu solución. Ejecútala con:
// dart run practicas/04-polimorfismo/reto.dart

abstract class Empleado {
  final String nombre;
  Empleado(this.nombre);

  double calcularPago();
}

class EmpleadoFijo extends Empleado {
  // TODO: salario fijo

  EmpleadoFijo(super.nombre);

  @override
  double calcularPago() {
    // TODO: devuelve el pago fijo
    throw UnimplementedError();
  }
}

class EmpleadoPorHoras extends Empleado {
  // TODO: horas trabajadas y tarifa por hora

  EmpleadoPorHoras(super.nombre);

  @override
  double calcularPago() {
    // TODO: devuelve el pago por horas
    throw UnimplementedError();
  }
}

void main() {
  // TODO: crea una List<Empleado> con ambos tipos y muestra su pago
}
