// Proyecto 03 - Kanban reactivo
//
// Esqueleto de partida. Completa los TODO siguiendo `enunciado.md`.
// Compara con `solucion/kanban.dart`. Debe quedar limpio con `dart analyze`.

import 'dart:async';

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
    if (id is! String || id.isEmpty || titulo is! String || titulo.isEmpty) {
      throw const FormatException('tarjeta inválida');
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

  Columna({required this.id, required this.titulo});

  // TODO: expón las tarjetas como lista no modificable.
  List<Tarjeta> get tarjetas => throw UnimplementedError();

  // TODO: cantidad de tarjetas.
  int get cantidad => throw UnimplementedError();

  // TODO: agrega la tarjeta al final o en `indice`.
  void agregar(Tarjeta tarjeta, {int? indice}) => throw UnimplementedError();

  // TODO: índice de la tarjeta o -1.
  int indiceDe(String tarjetaId) => throw UnimplementedError();

  // TODO: quita y retorna la tarjeta, o null si no existe.
  Tarjeta? quitar(String tarjetaId) => throw UnimplementedError();

  Map<String, Object?> toJson() => <String, Object?>{
        'id': id,
        'titulo': titulo,
        'tarjetas': tarjetas.map((tarjeta) => tarjeta.toJson()).toList(),
      };

  factory Columna.fromJson(Map<String, Object?> json) {
    final id = json['id'];
    final titulo = json['titulo'];
    final tarjetas = json['tarjetas'];
    if (id is! String || id.isEmpty || titulo is! String || titulo.isEmpty) {
      throw const FormatException('columna inválida');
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

  // TODO: expón un Stream<EventoTablero> broadcast.
  Stream<EventoTablero> get eventos => throw UnimplementedError();

  // TODO: columnas en orden de inserción (lista no modificable).
  List<Columna> get columnas => throw UnimplementedError();

  // TODO: registra la columna y rechaza duplicados.
  void agregarColumna(Columna columna) => throw UnimplementedError();

  // TODO: retorna la columna o lanza TableroException.
  Columna columna(String id) => throw UnimplementedError();

  // TODO: busca una tarjeta por id en todas las columnas.
  Tarjeta? tarjeta(String tarjetaId) => throw UnimplementedError();

  // TODO: id de la columna que contiene la tarjeta, o null.
  String? columnaDe(String tarjetaId) => throw UnimplementedError();

  // TODO: agrega la tarjeta y emite TarjetaAgregada.
  void agregarTarjeta(String columnaId, Tarjeta tarjeta, {int? indice}) =>
      throw UnimplementedError();

  // TODO: elimina la tarjeta, emite TarjetaEliminada y la retorna.
  Tarjeta eliminarTarjeta(String tarjetaId) => throw UnimplementedError();

  // TODO: mueve la tarjeta y emite TarjetaMovida.
  void moverTarjeta(String tarjetaId, String destinoId, {int? indice}) =>
      throw UnimplementedError();

  Map<String, Object?> toJson() => throw UnimplementedError();

  String toJsonTexto() => throw UnimplementedError();

  factory Tablero.fromJson(Map<String, Object?> json) =>
      throw UnimplementedError();

  static Tablero desdeJsonTexto(String texto) => throw UnimplementedError();

  Future<void> cerrar() => throw UnimplementedError();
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

  // TODO: tablero.agregarTarjeta(columnaId, tarjeta).
  @override
  void ejecutar(Tablero tablero) => throw UnimplementedError();

  // TODO: tablero.eliminarTarjeta(tarjeta.id).
  @override
  void deshacer(Tablero tablero) => throw UnimplementedError();
}

class MoverTarjeta implements Comando {
  final String tarjetaId;
  final String destinoId;

  MoverTarjeta({required this.tarjetaId, required this.destinoId});

  @override
  String get descripcion => 'mover $tarjetaId a $destinoId';

  // TODO: recuerda el origen y mueve.
  @override
  void ejecutar(Tablero tablero) => throw UnimplementedError();

  // TODO: vuelve a la columna de origen.
  @override
  void deshacer(Tablero tablero) => throw UnimplementedError();
}

class EliminarTarjeta implements Comando {
  final String tarjetaId;

  EliminarTarjeta(this.tarjetaId);

  @override
  String get descripcion => 'eliminar $tarjetaId';

  // TODO: recuerda columna, posición y tarjeta; luego elimina.
  @override
  void ejecutar(Tablero tablero) => throw UnimplementedError();

  // TODO: reinserta la tarjeta en su posición.
  @override
  void deshacer(Tablero tablero) => throw UnimplementedError();
}

class HistorialComandos {
  // TODO: pilas de realizados y deshechos.
  bool get puedeDeshacer => throw UnimplementedError();

  bool get puedeRehacer => throw UnimplementedError();

  void ejecutar(Comando comando, Tablero tablero) => throw UnimplementedError();

  void deshacer(Tablero tablero) => throw UnimplementedError();

  void rehacer(Tablero tablero) => throw UnimplementedError();
}
