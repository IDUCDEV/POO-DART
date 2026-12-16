// Reto 03 - Herencia
// Completa la solucion segun practicas/03-herencia/reto.md

class Vehiculo {
  String marca;
  double precio;
  Vehiculo(this.marca, this.precio);
  void describir() {
    print('El vehiculo es de marca $marca y su precio es: $precio');
  }
}

class Auto extends Vehiculo {
  // atributo propio y constructor con super.
  double velocidad;
  Auto(this.velocidad, String marca, double precio) : super(marca, precio);
  void tocarBocina() {
    // Comportamiento propio
    print("tocando bocinas");
  }
}

class Bicicleta extends Vehiculo {
  // atributo propio y constructor con super
  String propietario;
  Bicicleta(this.propietario, String marca, double precio)
      : super(marca, precio);

  void pedalear() {
    // comportamiento propio
    print("estoy dedaleando");
  }

  @override
  void describir() {
    //implement describir
    super.describir();
    print("la bicicleta tiene su propio metodo para describir");
  }
}

void main() {
  // crea instancias y usa metodos heredados/propios
  final padreCarro = Vehiculo("chevette", 30000);
  final bicycle = Bicicleta("propietario", "Toyota", 24.5);
  final coche = Auto(10000, "mvb", 200.00);

  padreCarro.describir();
  bicycle.describir();
  coche.tocarBocina();
  print('Reto 03: implementa tu solucion en este archivo.');
}
