import 'dart:convert';

/// Reloj inyectable para que las reglas de fechas sean deterministas en tests.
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

class RelojMutable implements Reloj {
  DateTime _momento;

  RelojMutable(this._momento);

  @override
  DateTime ahora() => _momento;

  void avanzar(Duration duracion) => _momento = _momento.add(duracion);

  void fijar(DateTime momento) => _momento = momento;
}

/// Identificador de libro con igualdad estructural.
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

/// Identificador de socio con igualdad estructural.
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

  Dinero operator *(int factor) {
    if (factor < 0) {
      throw ArgumentError.value(factor, 'factor', 'No puede ser negativo');
    }
    return Dinero(centavos * factor, moneda);
  }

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

/// Estrategia de cálculo de multa por retraso.
abstract interface class MultaPolicy {
  Dinero calcular(int diasRetraso, Dinero tarifaDiaria);
}

class MultaLineal implements MultaPolicy {
  const MultaLineal();

  @override
  Dinero calcular(int diasRetraso, Dinero tarifaDiaria) =>
      tarifaDiaria * (diasRetraso < 0 ? 0 : diasRetraso);
}

class MultaConTope implements MultaPolicy {
  final Dinero tope;

  const MultaConTope(this.tope);

  @override
  Dinero calcular(int diasRetraso, Dinero tarifaDiaria) {
    final base = tarifaDiaria * (diasRetraso < 0 ? 0 : diasRetraso);
    return base.compareTo(tope) > 0 ? tope : base;
  }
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

  Map<String, Object?> toJson() => <String, Object?>{
        'isbn': isbn.valor,
        'titulo': titulo,
        'autor': autor,
        'ejemplaresTotales': ejemplaresTotales,
      };

  factory Libro.fromJson(Map<String, Object?> json) {
    final isbn = json['isbn'];
    final titulo = json['titulo'];
    final autor = json['autor'];
    final ejemplares = json['ejemplaresTotales'];
    if (isbn is! String || isbn.isEmpty) {
      throw const FormatException('isbn inválido');
    }
    if (titulo is! String || titulo.isEmpty) {
      throw const FormatException('titulo inválido');
    }
    if (autor is! String || autor.isEmpty) {
      throw const FormatException('autor inválido');
    }
    if (ejemplares is! int || ejemplares <= 0) {
      throw const FormatException('ejemplaresTotales inválido');
    }
    return Libro(
      isbn: ISBN(isbn),
      titulo: titulo,
      autor: autor,
      ejemplaresTotales: ejemplares,
    );
  }
}

class Socio {
  final SocioId id;
  final String nombre;

  const Socio({required this.id, required this.nombre});

  Map<String, Object?> toJson() => <String, Object?>{
        'id': id.valor,
        'nombre': nombre,
      };

  factory Socio.fromJson(Map<String, Object?> json) {
    final id = json['id'];
    final nombre = json['nombre'];
    if (id is! String || id.isEmpty) {
      throw const FormatException('id inválido');
    }
    if (nombre is! String || nombre.isEmpty) {
      throw const FormatException('nombre inválido');
    }
    return Socio(id: SocioId(id), nombre: nombre);
  }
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

  EstadoPrestamo estado(Reloj reloj) {
    final devolucion = fechaDevolucion;
    if (devolucion != null) {
      return PrestamoDevuelto(devolucion);
    }
    final ahora = reloj.ahora();
    if (ahora.isAfter(fechaVencimiento)) {
      final dias = ahora.difference(fechaVencimiento).inDays;
      return PrestamoVencido(dias <= 0 ? 1 : dias);
    }
    return PrestamoActivo(fechaVencimiento.difference(ahora).inDays);
  }

  bool get estaDevuelto => fechaDevolucion != null;

  Prestamo devolver(DateTime fecha) => Prestamo(
        id: id,
        isbn: isbn,
        socioId: socioId,
        fechaPrestamo: fechaPrestamo,
        fechaVencimiento: fechaVencimiento,
        fechaDevolucion: fecha,
      );

  Map<String, Object?> toJson() => <String, Object?>{
        'id': id,
        'isbn': isbn.valor,
        'socioId': socioId.valor,
        'fechaPrestamo': fechaPrestamo.toIso8601String(),
        'fechaVencimiento': fechaVencimiento.toIso8601String(),
        'fechaDevolucion': fechaDevolucion?.toIso8601String(),
      };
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
  final Reloj _reloj;
  final MultaPolicy _multaPolicy;
  final Dinero _tarifaDiaria;
  final int _plazoDias;
  final int _maxPrestamosPorSocio;

  final Map<ISBN, Libro> _libros = <ISBN, Libro>{};
  final Map<SocioId, Socio> _socios = <SocioId, Socio>{};
  final Map<String, Prestamo> _prestamos = <String, Prestamo>{};
  int _secuencia = 0;

  Biblioteca({
    required Reloj reloj,
    MultaPolicy multaPolicy = const MultaLineal(),
    Dinero tarifaDiaria = const Dinero(50, 'EUR'),
    int plazoDias = 14,
    int maxPrestamosPorSocio = 3,
  })  : _reloj = reloj,
        _multaPolicy = multaPolicy,
        _tarifaDiaria = tarifaDiaria,
        _plazoDias = plazoDias,
        _maxPrestamosPorSocio = maxPrestamosPorSocio;

  void registrarLibro(Libro libro) => _libros[libro.isbn] = libro;

  void registrarSocio(Socio socio) => _socios[socio.id] = socio;

  Libro? libro(ISBN isbn) => _libros[isbn];

  Socio? socio(SocioId id) => _socios[id];

  Iterable<Prestamo> get prestamos => _prestamos.values;

  int ejemplaresDisponibles(ISBN isbn) {
    final libro = _libros[isbn];
    if (libro == null) {
      return 0;
    }
    final activos = _prestamos.values
        .where((prestamo) => prestamo.isbn == isbn && !prestamo.estaDevuelto)
        .length;
    return libro.ejemplaresTotales - activos;
  }

  List<Prestamo> prestamosDe(SocioId id) => _prestamos.values
      .where((prestamo) => prestamo.socioId == id && !prestamo.estaDevuelto)
      .toList(growable: false);

  Prestamo prestar(ISBN isbn, SocioId socioId) {
    if (!_libros.containsKey(isbn)) {
      throw LibroNoEncontradoException(isbn);
    }
    if (!_socios.containsKey(socioId)) {
      throw SocioNoEncontradoException(socioId);
    }
    if (ejemplaresDisponibles(isbn) <= 0) {
      throw SinEjemplaresException(isbn);
    }
    if (prestamosDe(socioId).length >= _maxPrestamosPorSocio) {
      throw LimitePrestamosException(socioId);
    }
    final ahora = _reloj.ahora();
    final prestamo = Prestamo(
      id: 'P${++_secuencia}',
      isbn: isbn,
      socioId: socioId,
      fechaPrestamo: ahora,
      fechaVencimiento: ahora.add(Duration(days: _plazoDias)),
    );
    _prestamos[prestamo.id] = prestamo;
    return prestamo;
  }

  /// Devuelve el préstamo y retorna la multa aplicada (cero si está en plazo).
  Dinero devolver(String prestamoId) {
    final prestamo = _prestamos[prestamoId];
    if (prestamo == null) {
      throw PrestamoNoEncontradoException(prestamoId);
    }
    if (prestamo.estaDevuelto) {
      throw const BibliotecaException('El préstamo ya fue devuelto');
    }
    final ahora = _reloj.ahora();
    final estado = prestamo.estado(_reloj);
    final diasRetraso = estado is PrestamoVencido ? estado.diasRetraso : 0;
    _prestamos[prestamoId] = prestamo.devolver(ahora);
    return _multaPolicy.calcular(diasRetraso, _tarifaDiaria);
  }

  String catalogoAJson() => jsonEncode(
        _libros.values.map((libro) => libro.toJson()).toList(growable: false),
      );

  void cargarCatalogoDesdeJson(String texto) {
    final decodificado = jsonDecode(texto);
    if (decodificado is! List<dynamic>) {
      throw const FormatException('El catálogo debe ser una lista JSON');
    }
    for (final item in decodificado) {
      if (item is! Map<String, dynamic>) {
        throw const FormatException('Cada libro debe ser un objeto JSON');
      }
      registrarLibro(Libro.fromJson(Map<String, Object?>.from(item)));
    }
  }
}
