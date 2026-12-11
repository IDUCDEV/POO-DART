// Reto 04 - Polimorfismo
// Completa la solucion segun practicas/04-polimorfismo/reto.md

abstract class Empleado {
  final String nombre;
  Empleado(this.nombre);

  double calcularPago();
}

class EmpleadoFijo extends Empleado {
  // TODO: salario mensual y constructor

  EmpleadoFijo(String nombre) : super(nombre);

  @override
  double calcularPago() {
    // TODO: retorna el pago fijo
    return 0;
  }
}

class EmpleadoPorHoras extends Empleado {
  // TODO: horas trabajadas, tarifa por hora y constructor

  EmpleadoPorHoras(String nombre) : super(nombre);

  @override
  double calcularPago() {
    // TODO: retorna horas * tarifa
    return 0;
  }
}

void main() {
  // TODO: lista polimorfica de Empleado y recorrido con una sola llamada
  print('Reto 04: implementa tu solucion en este archivo.');
}
