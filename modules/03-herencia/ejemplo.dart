class Animal {
  final String nombre;

  Animal(this.nombre);

  void comer() {
    print('$nombre esta comiendo.');
  }
}

class Perro extends Animal {
  final String raza;

  Perro(String nombre, this.raza) : super(nombre);

  void ladrar() {
    print('$nombre ($raza) dice: Guau!');
  }
}

class Gato extends Animal {
  final bool indoor;

  Gato(String nombre, {this.indoor = true}) : super(nombre);

  void maullar() {
    final tipo = indoor ? 'de interior' : 'aventurero';
    print('$nombre ($tipo) dice: Miau!');
  }
}

void main() {
  final perro = Perro('Toby', 'Labrador');
  final gato = Gato('Mishi', indoor: true);

  // Metodos heredados de Animal
  perro.comer();
  gato.comer();

  // Metodos propios de cada subclase
  perro.ladrar();
  gato.maullar();

  // Una subclase "es un" Animal
  final List<Animal> animales = [perro, gato];
  print('Animales en la lista: ${animales.map((a) => a.nombre).join(', ')}');
}
