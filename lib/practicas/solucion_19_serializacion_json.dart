import 'dart:convert';

class FormatoEventoInvalidoException implements Exception {
  final String mensaje;

  const FormatoEventoInvalidoException(this.mensaje);

  @override
  String toString() => 'FormatoEventoInvalidoException: $mensaje';
}

sealed class Evento {
  const Evento();

  String get tipo;

  Map<String, Object?> toJson();

  String toJsonTexto() => jsonEncode(toJson());

  static Evento desdeJsonTexto(String texto) {
    Object? decodificado;
    try {
      decodificado = jsonDecode(texto);
    } on FormatException catch (error) {
      throw FormatoEventoInvalidoException('JSON inválido: ${error.message}');
    }
    if (decodificado is! Map<String, dynamic>) {
      throw const FormatoEventoInvalidoException('El JSON debe ser un objeto');
    }
    return Evento.fromJson(Map<String, Object?>.from(decodificado));
  }

  static Evento fromJson(Map<String, Object?> json) {
    final tipo = json['tipo'];
    if (tipo is! String) {
      throw const FormatoEventoInvalidoException('Falta el campo "tipo"');
    }
    return switch (tipo) {
      'inicio_sesion' => InicioSesion.fromJson(json),
      'compra' => Compra.fromJson(json),
      _ => throw FormatoEventoInvalidoException('Tipo de evento desconocido: $tipo'),
    };
  }
}

class InicioSesion extends Evento {
  final String usuario;
  final DateTime momento;

  const InicioSesion({required this.usuario, required this.momento});

  @override
  String get tipo => 'inicio_sesion';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
        'tipo': tipo,
        'usuario': usuario,
        'momento': momento.toIso8601String(),
      };

  factory InicioSesion.fromJson(Map<String, Object?> json) {
    final usuario = json['usuario'];
    final momento = json['momento'];
    if (usuario is! String || usuario.isEmpty) {
      throw const FormatoEventoInvalidoException('usuario inválido');
    }
    if (momento is! String) {
      throw const FormatoEventoInvalidoException('momento inválido');
    }
    late final DateTime fecha;
    try {
      fecha = DateTime.parse(momento);
    } on FormatException catch (error) {
      throw FormatoEventoInvalidoException('momento inválido: ${error.message}');
    }
    return InicioSesion(usuario: usuario, momento: fecha);
  }
}

class Compra extends Evento {
  final String productoId;
  final int cantidad;
  final int totalCentavos;

  const Compra({
    required this.productoId,
    required this.cantidad,
    required this.totalCentavos,
  });

  @override
  String get tipo => 'compra';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
        'tipo': tipo,
        'productoId': productoId,
        'cantidad': cantidad,
        'totalCentavos': totalCentavos,
      };

  factory Compra.fromJson(Map<String, Object?> json) {
    final productoId = json['productoId'];
    final cantidad = json['cantidad'];
    final totalCentavos = json['totalCentavos'];
    if (productoId is! String || productoId.isEmpty) {
      throw const FormatoEventoInvalidoException('productoId inválido');
    }
    if (cantidad is! int || cantidad <= 0) {
      throw const FormatoEventoInvalidoException('cantidad inválida');
    }
    if (totalCentavos is! int || totalCentavos < 0) {
      throw const FormatoEventoInvalidoException('totalCentavos inválido');
    }
    return Compra(
      productoId: productoId,
      cantidad: cantidad,
      totalCentavos: totalCentavos,
    );
  }
}
