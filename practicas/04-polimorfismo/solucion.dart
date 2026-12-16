// Reto 04 - Polimorfismo
// Completa la solucion segun practicas/04-polimorfismo/reto.md

abstract class Empleado {
  final String nombre;
  Empleado(this.nombre);

  double calcularPago();
  void describir();
}

class EmpleadoFijo extends Empleado {
  // salario mensual y constructor
  final double salario;

  EmpleadoFijo(this.salario, String nombre) : super(nombre);

  @override
  double calcularPago() {
    // retorna el pago fijo
    return salario * 2;
  }

  @override
  void describir() {
    // implement describir
    print('el empleado $nombre es fijo y gana $salario al mes');
  }
}

class EmpleadoPorHoras extends Empleado {
  // horas trabajadas, tarifa por hora y constructor
  final double horasTrabajadas;
  final double tarifaPorHora;

  EmpleadoPorHoras(this.horasTrabajadas, this.tarifaPorHora, String nombre)
      : super(nombre);

  @override
  double calcularPago() {
    // retorna horas * tarifa
    return horasTrabajadas * tarifaPorHora;
  }

  @override
  void describir() {
    // implement describir
    print(
        'El empleado $nombre gana por horas, su tarifa es $tarifaPorHora y trabaja $horasTrabajadas a las semana');
    print('y su sueldo al mes es: ${calcularPago()}');
  }
}

void main() {
  // lista polimorfica de Empleado y recorrido con una sola llamada
  final List<Empleado> empleados = [
    EmpleadoFijo(1000, "Isaac Urdaneta"),
    EmpleadoPorHoras(50, 15, "José Reyes")
  ];

  print('Reto 04: implementa tu solucion en este archivo.');

  for (var empleado in empleados) {
    empleado.describir();
  }
}
