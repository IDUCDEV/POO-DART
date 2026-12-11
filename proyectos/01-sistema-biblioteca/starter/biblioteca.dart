// Proyecto 01 - Sistema de biblioteca
//
// Esqueleto de partida. Completa los métodos marcados con TODO siguiendo
// `enunciado.md` y `rubrica.md`. Compara con `solucion/biblioteca.dart`.
//
// Este archivo debe quedar limpio con `dart analyze`.

abstract interface class Reloj {
  DateTime ahora();
}

class RelojSistema implements Reloj {
  const RelojSistema();

  @override
  DateTime ahora() => DateTime.now();
}

class RelojFijo implements Reloj {
  final DateTime momento;

  const RelojFijo(this.momento);

  @override
  DateTime ahora() => momento;
}

class ISBN {
  final String valor;

  const ISBN(this.valor);

  @override
  bool operator ==(Object other) => other is ISBN && other.valor == valor;

  @override
  int get hashCode => valor.hashCode;

  @override
  String toString() => valor;
}

class SocioId {
  final String valor;

  const SocioId(this.valor);

  @override
  bool operator ==(Object other) => other is SocioId && other.valor == valor;

  @override
  int get hashCode => valor.hashCode;

  @override
  String toString() => valor;
}

class Dinero implements Comparable<Dinero> {
  final int centavos;
  final String moneda;

  const Dinero(this.centavos, this.moneda);

  factory Dinero.desde(double cantidad, String moneda) =>
      Dinero((cantidad * 100).round(), moneda);

  Dinero operator +(Dinero otro) {
    if (otro.moneda != moneda) {
      throw ArgumentError('No se pueden sumar $moneda con ${otro.moneda}');
    }
    return Dinero(centavos + otro.centavos, moneda);
  }

  Dinero operator *(int factor) => Dinero(centavos * factor, moneda);

  @override
  int compareTo(Dinero otro) => centavos.compareTo(otro.centavos);

  @override
  bool operator ==(Object other) =>
      other is Dinero && other.centavos == centavos && other.moneda == moneda;

  @override
  int get hashCode => Object.hash(centavos, moneda);

  @override
  String toString() => '${(centavos / 100).toStringAsFixed(2)} $moneda';
}

/// TODO: implementa el patrón Strategy para el cálculo de multas.
abstract interface class MultaPolicy {
  Dinero calcular(int diasRetraso, Dinero tarifaDiaria);
}

class MultaLineal implements MultaPolicy {
  const MultaLineal();

  // TODO: multa = tarifaDiaria * diasRetraso (días negativos cuentan como 0).
  @override
  Dinero calcular(int diasRetraso, Dinero tarifaDiaria) =>
      throw UnimplementedError();
}

class MultaConTope implements MultaPolicy {
  final Dinero tope;

  const MultaConTope(this.tope);

  // TODO: aplica la multa lineal sin superar `tope`.
  @override
  Dinero calcular(int diasRetraso, Dinero tarifaDiaria) =>
      throw UnimplementedError();
}

sealed class EstadoPrestamo {
  const EstadoPrestamo();
}

class PrestamoActivo extends EstadoPrestamo {
  final int diasRestantes;

  const PrestamoActivo(this.diasRestantes);
}

class PrestamoVencido extends EstadoPrestamo {
  final int diasRetraso;

  const PrestamoVencido(this.diasRetraso);
}

class PrestamoDevuelto extends EstadoPrestamo {
  final DateTime fechaDevolucion;

  const PrestamoDevuelto(this.fechaDevolucion);
}

class Libro {
  final ISBN isbn;
  final String titulo;
  final String autor;
  final int ejemplaresTotales;

  const Libro({
    required this.isbn,
    required this.titulo,
    required this.autor,
    required this.ejemplaresTotales,
  });

  Libro copyWithEjemplares(int ejemplares) => Libro(
        isbn: isbn,
        titulo: titulo,
        autor: autor,
        ejemplaresTotales: ejemplares,
      );

  // TODO: serializa a Map<String, Object?>.
  Map<String, Object?> toJson() => throw UnimplementedError();

  // TODO: valida tipos y campos antes de construir el Libro.
  factory Libro.fromJson(Map<String, Object?> json) =>
      throw UnimplementedError();
}

class Socio {
  final SocioId id;
  final String nombre;

  const Socio({required this.id, required this.nombre});
}

class Prestamo {
  final String id;
  final ISBN isbn;
  final SocioId socioId;
  final DateTime fechaPrestamo;
  final DateTime fechaVencimiento;
  final DateTime? fechaDevolucion;

  const Prestamo({
    required this.id,
    required this.isbn,
    required this.socioId,
    required this.fechaPrestamo,
    required this.fechaVencimiento,
    this.fechaDevolucion,
  });

  bool get estaDevuelto => fechaDevolucion != null;

  // TODO: devuelve PrestamoActivo, PrestamoVencido o PrestamoDevuelto según `reloj`.
  EstadoPrestamo estado(Reloj reloj) => throw UnimplementedError();

  // TODO: retorna una copia con `fechaDevolucion` fijada.
  Prestamo devolver(DateTime fecha) => throw UnimplementedError();
}

class BibliotecaException implements Exception {
  final String mensaje;

  const BibliotecaException(this.mensaje);

  @override
  String toString() => '$runtimeType: $mensaje';
}

class LibroNoEncontradoException extends BibliotecaException {
  const LibroNoEncontradoException(ISBN isbn)
      : super('Libro no encontrado: $isbn');
}

class SocioNoEncontradoException extends BibliotecaException {
  const SocioNoEncontradoException(SocioId id)
      : super('Socio no encontrado: $id');
}

class SinEjemplaresException extends BibliotecaException {
  const SinEjemplaresException(ISBN isbn)
      : super('Sin ejemplares disponibles: $isbn');
}

class LimitePrestamosException extends BibliotecaException {
  const LimitePrestamosException(SocioId id)
      : super('Límite de préstamos alcanzado: $id');
}

class PrestamoNoEncontradoException extends BibliotecaException {
  const PrestamoNoEncontradoException(String id)
      : super('Préstamo no encontrado: $id');
}

class Biblioteca {
  Biblioteca({
    required Reloj reloj,
    MultaPolicy multaPolicy = const MultaLineal(),
    Dinero tarifaDiaria = const Dinero(50, 'EUR'),
    int plazoDias = 14,
    int maxPrestamosPorSocio = 3,
  });

  // TODO: guarda el catálogo y los socios en memoria.
  void registrarLibro(Libro libro) => throw UnimplementedError();

  void registrarSocio(Socio socio) => throw UnimplementedError();

  // TODO: totales menos préstamos activos de ese ISBN.
  int ejemplaresDisponibles(ISBN isbn) => throw UnimplementedError();

  // TODO: valida libro, socio, disponibilidad y límite; crea y guarda el préstamo.
  Prestamo prestar(ISBN isbn, SocioId socioId) => throw UnimplementedError();

  // TODO: calcula la multa con la política y marca el préstamo como devuelto.
  Dinero devolver(String prestamoId) => throw UnimplementedError();

  // TODO: préstamos activos (no devueltos) del socio.
  List<Prestamo> prestamosDe(SocioId id) => throw UnimplementedError();
}
