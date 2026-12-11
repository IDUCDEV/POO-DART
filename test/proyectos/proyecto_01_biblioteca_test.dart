import 'package:dart_poo_lab/proyectos/biblioteca.dart';
import 'package:test/test.dart';

void main() {
  group('Proyecto 01 - Sistema de biblioteca', () {
    const isbn = ISBN('978-1');
    const socioId = SocioId('s1');

    Libro libro({int ejemplares = 2}) => const Libro(
          isbn: isbn,
          titulo: 'Dart en profundidad',
          autor: 'Ada',
          ejemplaresTotales: 0,
        ).copyWithEjemplares(ejemplares);

    Biblioteca bibliotecaCon(
      Reloj reloj, {
      MultaPolicy? multa,
      int maximo = 3,
      int ejemplares = 2,
    }) {
      final biblioteca = Biblioteca(
        reloj: reloj,
        multaPolicy: multa ?? const MultaLineal(),
        maxPrestamosPorSocio: maximo,
      );
      biblioteca.registrarLibro(libro(ejemplares: ejemplares));
      biblioteca.registrarSocio(const Socio(id: socioId, nombre: 'Ana'));
      return biblioteca;
    }

    test('Dinero y value objects tienen igualdad estructural', () {
      // Act & Assert
      expect(const Dinero(100, 'EUR'), equals(const Dinero(100, 'EUR')));
      expect(const Dinero(100, 'EUR').hashCode,
          equals(const Dinero(100, 'EUR').hashCode));
      expect(const ISBN('x'), equals(const ISBN('x')));
      expect(const SocioId('s'), isNot(equals(const SocioId('t'))));
    });

    test('Libro serializa a JSON y reconstruye sus campos', () {
      // Arrange
      final original = libro();

      // Act
      final recuperado = Libro.fromJson(original.toJson());

      // Assert
      expect(recuperado.isbn, equals(original.isbn));
      expect(recuperado.titulo, equals(original.titulo));
      expect(recuperado.autor, equals(original.autor));
      expect(recuperado.ejemplaresTotales, equals(2));
    });

    test('estado del préstamo pasa de activo a vencido y devuelto', () {
      // Arrange
      final reloj = RelojMutable(DateTime.utc(2026, 1, 1));
      final biblioteca = bibliotecaCon(reloj);
      final prestamo = biblioteca.prestar(isbn, socioId);

      // Act & Assert
      expect(prestamo.estado(reloj), isA<PrestamoActivo>());

      reloj.avanzar(const Duration(days: 20));
      final vencido = prestamo.estado(reloj);
      expect(vencido, isA<PrestamoVencido>());
      expect((vencido as PrestamoVencido).diasRetraso, equals(6));

      final devuelto = prestamo.devolver(reloj.ahora());
      expect(devuelto.estado(reloj), isA<PrestamoDevuelto>());
    });

    test('prestar valida libro, socio y disponibilidad', () {
      // Arrange
      final reloj = RelojFijo(DateTime.utc(2026, 1, 1));
      final biblioteca = bibliotecaCon(reloj, maximo: 5);
      biblioteca.registrarLibro(
        const Libro(
          isbn: ISBN('unico'),
          titulo: 'Único',
          autor: 'Autor',
          ejemplaresTotales: 1,
        ),
      );

      // Act & Assert
      expect(
        () => biblioteca.prestar(const ISBN('no-existe'), socioId),
        throwsA(isA<LibroNoEncontradoException>()),
      );
      expect(
        () => biblioteca.prestar(isbn, const SocioId('no-existe')),
        throwsA(isA<SocioNoEncontradoException>()),
      );

      biblioteca.prestar(const ISBN('unico'), socioId);
      expect(
        () => biblioteca.prestar(const ISBN('unico'), socioId),
        throwsA(isA<SinEjemplaresException>()),
      );
    });

    test('respeta el límite de préstamos por socio', () {
      // Arrange
      final reloj = RelojFijo(DateTime.utc(2026, 1, 1));
      final biblioteca = bibliotecaCon(reloj, maximo: 2, ejemplares: 5);

      // Act
      biblioteca.prestar(isbn, socioId);
      biblioteca.prestar(isbn, socioId);

      // Assert
      expect(biblioteca.prestamosDe(socioId), hasLength(2));
      expect(
        () => biblioteca.prestar(isbn, socioId),
        throwsA(isA<LimitePrestamosException>()),
      );
    });

    test('devolución en plazo no genera multa', () {
      // Arrange
      final reloj = RelojMutable(DateTime.utc(2026, 1, 1));
      final biblioteca = bibliotecaCon(reloj);
      final prestamo = biblioteca.prestar(isbn, socioId);

      // Act
      reloj.avanzar(const Duration(days: 5));
      final multa = biblioteca.devolver(prestamo.id);

      // Assert
      expect(multa, equals(const Dinero(0, 'EUR')));
      expect(biblioteca.ejemplaresDisponibles(isbn), equals(2));
    });

    test('devolución tardía aplica la política de multa', () {
      // Arrange
      final reloj = RelojMutable(DateTime.utc(2026, 1, 1));
      final biblioteca = bibliotecaCon(reloj);
      final prestamo = biblioteca.prestar(isbn, socioId);

      // Act
      reloj.avanzar(const Duration(days: 20));
      final multa = biblioteca.devolver(prestamo.id);

      // Assert
      expect(multa, equals(const Dinero(300, 'EUR')));
    });

    test('MultaConTope limita la multa máxima', () {
      // Arrange
      final reloj = RelojMutable(DateTime.utc(2026, 1, 1));
      final biblioteca = bibliotecaCon(
        reloj,
        multa: const MultaConTope(Dinero(200, 'EUR')),
      );
      final prestamo = biblioteca.prestar(isbn, socioId);

      // Act
      reloj.avanzar(const Duration(days: 20));
      final multa = biblioteca.devolver(prestamo.id);

      // Assert
      expect(multa, equals(const Dinero(200, 'EUR')));
    });

    test('devuelve error al devolver un préstamo inexistente o repetido', () {
      // Arrange
      final reloj = RelojFijo(DateTime.utc(2026, 1, 1));
      final biblioteca = bibliotecaCon(reloj);
      final prestamo = biblioteca.prestar(isbn, socioId);
      biblioteca.devolver(prestamo.id);

      // Act & Assert
      expect(
        () => biblioteca.devolver('P999'),
        throwsA(isA<PrestamoNoEncontradoException>()),
      );
      expect(
        () => biblioteca.devolver(prestamo.id),
        throwsA(isA<BibliotecaException>()),
      );
    });

    test('catálogo JSON hace round-trip completo', () {
      // Arrange
      final biblioteca = bibliotecaCon(RelojFijo(DateTime.utc(2026, 1, 1)));
      final json = biblioteca.catalogoAJson();

      // Act
      final otra = Biblioteca(reloj: RelojFijo(DateTime.utc(2026, 1, 1)));
      otra.cargarCatalogoDesdeJson(json);

      // Assert
      expect(otra.libro(isbn)?.titulo, equals('Dart en profundidad'));
    });
  });
}
