class Persona {
  String nombre;
  int edad;

  Persona(this.nombre, this.edad);

  void saludar() {
    print('Hola, soy $nombre y tengo $edad años.');
  }

  void cumplirAnios() {
    edad++;
    print('$nombre cumplió años. Ahora tiene $edad.');
  }
}

void main() {
  // Objetos: instancias concretas de la clase Persona
  final ana = Persona('Ana', 20);
  final luis = Persona('Luis', 25);

  ana.saludar();
  luis.saludar();

  ana.cumplirAnios();
  ana.saludar(); // el estado de Ana cambió; el de Luis no
}
