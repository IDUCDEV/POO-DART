import 'package:dart_poo_lab/proyectos/biblioteca.dart';

void main() {
  final reloj = RelojMutable(DateTime.utc(2026, 1, 1));
  final biblioteca = Biblioteca(reloj: reloj);

  biblioteca.registrarLibro(
    const Libro(
      isbn: ISBN('978-1'),
      titulo: 'Dart en profundidad',
      autor: 'Ada Lovelace',
      ejemplaresTotales: 2,
    ),
  );
  biblioteca.registrarSocio(const Socio(id: SocioId('s1'), nombre: 'Ana'));

  final prestamo = biblioteca.prestar(const ISBN('978-1'), const SocioId('s1'));
  print(
      'Préstamo ${prestamo.id} vence el ${prestamo.fechaVencimiento.toIso8601String()}');
  print(
      'Disponibles: ${biblioteca.ejemplaresDisponibles(const ISBN('978-1'))}');
  print('Estado: ${prestamo.estado(reloj).runtimeType}');

  reloj.avanzar(const Duration(days: 20));
  final multa = biblioteca.devolver(prestamo.id);
  print('Multa por devolución tardía: $multa');
  print(
      'Disponibles tras devolver: ${biblioteca.ejemplaresDisponibles(const ISBN('978-1'))}');

  final json = biblioteca.catalogoAJson();
  print('Catálogo JSON: $json');
}
