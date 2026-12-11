import 'dart:async';
import 'dart:convert';

class Tarjeta {
  final String id;
  final String titulo;

  const Tarjeta({required this.id, required this.titulo});

  Map<String, Object?> toJson() => <String, Object?>{
        'id': id,
        'titulo': titulo,
      };

  factory Tarjeta.fromJson(Map<String, Object?> json) {
    final id = json['id'];
    final titulo = json['titulo'];
    if (id is! String || id.isEmpty) {
      throw const FormatException('id de tarjeta inválido');
    }
    if (titulo is! String || titulo.isEmpty) {
      throw const FormatException('titulo de tarjeta inválido');
    }
    return Tarjeta(id: id, titulo: titulo);
  }

  @override
  bool operator ==(Object other) =>
      other is Tarjeta && other.id == id && other.titulo == titulo;

  @override
  int get hashCode => Object.hash(id, titulo);
}

class Columna {
  final String id;
  final String titulo;
  final List<Tarjeta> _tarjetas = <Tarjeta>[];

  Columna({required this.id, required this.titulo});

  List<Tarjeta> get tarjetas => List<Tarjeta>.unmodifiable(_tarjetas);

  int get cantidad => _tarjetas.length;

  void agregar(Tarjeta tarjeta, {int? indice}) {
    if (indice == null || indice >= _tarjetas.length) {
      _tarjetas.add(tarjeta);
    } else {
      _tarjetas.insert(indice, tarjeta);
    }
  }

  int indiceDe(String tarjetaId) =>
      _tarjetas.indexWhere((tarjeta) => tarjeta.id == tarjetaId);

  Tarjeta? quitar(String tarjetaId) {
    final indice = indiceDe(tarjetaId);
    if (indice < 0) {
      return null;
    }
    return _tarjetas.removeAt(indice);
  }

  Map<String, Object?> toJson() => <String, Object?>{
        'id': id,
        'titulo': titulo,
        'tarjetas': _tarjetas.map((tarjeta) => tarjeta.toJson()).toList(),
      };

  factory Columna.fromJson(Map<String, Object?> json) {
    final id = json['id'];
    final titulo = json['titulo'];
    final tarjetas = json['tarjetas'];
    if (id is! String || id.isEmpty) {
      throw const FormatException('id de columna inválido');
    }
    if (titulo is! String || titulo.isEmpty) {
      throw const FormatException('titulo de columna inválido');
    }
    if (tarjetas is! List<dynamic>) {
      throw const FormatException('tarjetas inválidas');
    }
    final columna = Columna(id: id, titulo: titulo);
    for (final item in tarjetas) {
      if (item is! Map<String, dynamic>) {
        throw const FormatException('tarjeta inválida');
      }
      columna.agregar(Tarjeta.fromJson(Map<String, Object?>.from(item)));
    }
    return columna;
  }
}

sealed class EventoTablero {
  const EventoTablero();
}

class TarjetaAgregada extends EventoTablero {
  final String columnaId;
  final Tarjeta tarjeta;

  const TarjetaAgregada({required this.columnaId, required this.tarjeta});
}

class TarjetaMovida extends EventoTablero {
  final String tarjetaId;
  final String origenId;
  final String destinoId;

  const TarjetaMovida({
    required this.tarjetaId,
    required this.origenId,
    required this.destinoId,
  });
}

class TarjetaEliminada extends EventoTablero {
  final String columnaId;
  final Tarjeta tarjeta;

  const TarjetaEliminada({required this.columnaId, required this.tarjeta});
}

class TableroException implements Exception {
  final String mensaje;

  const TableroException(this.mensaje);

  @override
  String toString() => 'TableroException: $mensaje';
}

class Tablero {
  Tablero();

  final Map<String, Columna> _columnas = <String, Columna>{};
  final StreamController<EventoTablero> _controlador =
      StreamController<EventoTablero>.broadcast();

  Stream<EventoTablero> get eventos => _controlador.stream;

  List<Columna> get columnas => List<Columna>.unmodifiable(_columnas.values);

  void agregarColumna(Columna columna) {
    if (_columnas.containsKey(columna.id)) {
      throw TableroException('Columna duplicada: ${columna.id}');
    }
    _columnas[columna.id] = columna;
  }

  Columna columna(String id) {
    final columna = _columnas[id];
    if (columna == null) {
      throw TableroException('Columna no encontrada: $id');
    }
    return columna;
  }

  Tarjeta? tarjeta(String tarjetaId) {
    for (final columna in _columnas.values) {
      final indice = columna.indiceDe(tarjetaId);
      if (indice >= 0) {
        return columna.tarjetas[indice];
      }
    }
    return null;
  }

  String? columnaDe(String tarjetaId) {
    for (final columna in _columnas.values) {
      if (columna.indiceDe(tarjetaId) >= 0) {
        return columna.id;
      }
    }
    return null;
  }

  void agregarTarjeta(String columnaId, Tarjeta tarjeta, {int? indice}) {
    columna(columnaId).agregar(tarjeta, indice: indice);
    _controlador.add(TarjetaAgregada(columnaId: columnaId, tarjeta: tarjeta));
  }

  Tarjeta eliminarTarjeta(String tarjetaId) {
    for (final columna in _columnas.values) {
      final eliminada = columna.quitar(tarjetaId);
      if (eliminada != null) {
        _controlador.add(
          TarjetaEliminada(columnaId: columna.id, tarjeta: eliminada),
        );
        return eliminada;
      }
    }
    throw TableroException('Tarjeta no encontrada: $tarjetaId');
  }

  void moverTarjeta(String tarjetaId, String destinoId, {int? indice}) {
    final origenId = columnaDe(tarjetaId);
    if (origenId == null) {
      throw TableroException('Tarjeta no encontrada: $tarjetaId');
    }
    columna(destinoId);
    final tarjeta = columna(origenId).quitar(tarjetaId)!;
    columna(destinoId).agregar(tarjeta, indice: indice);
    _controlador.add(
      TarjetaMovida(
        tarjetaId: tarjetaId,
        origenId: origenId,
        destinoId: destinoId,
      ),
    );
  }

  Map<String, Object?> toJson() => <String, Object?>{
        'columnas': columnas.map((columna) => columna.toJson()).toList(),
      };

  String toJsonTexto() => jsonEncode(toJson());

  factory Tablero.fromJson(Map<String, Object?> json) {
    final columnas = json['columnas'];
    if (columnas is! List<dynamic>) {
      throw const FormatException('columnas inválidas');
    }
    final tablero = Tablero();
    for (final item in columnas) {
      if (item is! Map<String, dynamic>) {
        throw const FormatException('columna inválida');
      }
      tablero.agregarColumna(
        Columna.fromJson(Map<String, Object?>.from(item)),
      );
    }
    return tablero;
  }

  static Tablero desdeJsonTexto(String texto) {
    final decodificado = jsonDecode(texto);
    if (decodificado is! Map<String, dynamic>) {
      throw const FormatException('El tablero debe ser un objeto JSON');
    }
    return Tablero.fromJson(Map<String, Object?>.from(decodificado));
  }

  Future<void> cerrar() => _controlador.close();
}

abstract interface class Comando {
  String get descripcion;

  void ejecutar(Tablero tablero);

  void deshacer(Tablero tablero);
}

class AgregarTarjeta implements Comando {
  final String columnaId;
  final Tarjeta tarjeta;

  const AgregarTarjeta({required this.columnaId, required this.tarjeta});

  @override
  String get descripcion => 'agregar ${tarjeta.id}';

  @override
  void ejecutar(Tablero tablero) => tablero.agregarTarjeta(columnaId, tarjeta);

  @override
  void deshacer(Tablero tablero) => tablero.eliminarTarjeta(tarjeta.id);
}

class MoverTarjeta implements Comando {
  final String tarjetaId;
  final String destinoId;
  String? _origenId;

  MoverTarjeta({required this.tarjetaId, required this.destinoId});

  @override
  String get descripcion => 'mover $tarjetaId a $destinoId';

  @override
  void ejecutar(Tablero tablero) {
    _origenId = tablero.columnaDe(tarjetaId);
    tablero.moverTarjeta(tarjetaId, destinoId);
  }

  @override
  void deshacer(Tablero tablero) {
    final origen = _origenId;
    if (origen != null) {
      tablero.moverTarjeta(tarjetaId, origen);
    }
  }
}

class EliminarTarjeta implements Comando {
  final String tarjetaId;
  String? _columnaId;
  int _indice = -1;
  Tarjeta? _tarjeta;

  EliminarTarjeta(this.tarjetaId);

  @override
  String get descripcion => 'eliminar $tarjetaId';

  @override
  void ejecutar(Tablero tablero) {
    final columnaId = tablero.columnaDe(tarjetaId);
    if (columnaId == null) {
      throw TableroException('Tarjeta no encontrada: $tarjetaId');
    }
    final columna = tablero.columna(columnaId);
    _columnaId = columnaId;
    _indice = columna.indiceDe(tarjetaId);
    _tarjeta = tablero.eliminarTarjeta(tarjetaId);
  }

  @override
  void deshacer(Tablero tablero) {
    final columnaId = _columnaId;
    final tarjeta = _tarjeta;
    if (columnaId == null || tarjeta == null) {
      return;
    }
    tablero.agregarTarjeta(
      columnaId,
      tarjeta,
      indice: _indice < 0 ? null : _indice,
    );
  }
}

class HistorialComandos {
  final List<Comando> _realizados = <Comando>[];
  final List<Comando> _deshechos = <Comando>[];

  bool get puedeDeshacer => _realizados.isNotEmpty;

  bool get puedeRehacer => _deshechos.isNotEmpty;

  int get realizados => _realizados.length;

  void ejecutar(Comando comando, Tablero tablero) {
    comando.ejecutar(tablero);
    _realizados.add(comando);
    _deshechos.clear();
  }

  void deshacer(Tablero tablero) {
    if (_realizados.isEmpty) {
      return;
    }
    final comando = _realizados.removeLast();
    comando.deshacer(tablero);
    _deshechos.add(comando);
  }

  void rehacer(Tablero tablero) {
    if (_deshechos.isEmpty) {
      return;
    }
    final comando = _deshechos.removeLast();
    comando.ejecutar(tablero);
    _realizados.add(comando);
  }
}
