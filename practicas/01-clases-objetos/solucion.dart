// Reto 01 - Clases y objetos
// Solución completa según practicas/01-clases-objetos/reto.md

class Libro {
  final String titulo;
  final String autor;
  final int paginas;
  int paginasLeidas = 0;

  Libro(this.titulo, this.autor, this.paginas);

  void describir() {
    print('"$titulo", de $autor — $paginasLeidas/$paginas páginas leídas.');
  }

  void leer(int cantidad) {
    if (cantidad <= 0) {
      throw ArgumentError.value(cantidad, 'cantidad', 'Debe ser mayor que 0');
    }
    if (paginasLeidas + cantidad > paginas) {
      throw StateError('No puedes leer más páginas de las que tiene el libro');
    }
    paginasLeidas += cantidad;
  }
}

void main() {
  final libro1 = Libro('Si yo muero mañana', 'Stephen King', 1500);
  final libro2 = Libro('Cien años de soledad', 'Gabriel García Márquez', 500);

  // Cada objeto mantiene su propio estado.
  libro1.leer(24);
  libro2.leer(140);

  libro1.describir(); // 24/1500
  libro2.describir(); // 140/500
}
