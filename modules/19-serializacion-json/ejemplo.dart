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

  static Evento fromJson(Map<String, Object?> json) => switch (json['tipo']) {
        'login' => Login.fromJson(json),
        'compra' => Compra.fromJson(json),
        final String otro => throw FormatoEventoInvalidoException('Tipo desconocido: $otro'),
        _ => throw const FormatoEventoInvalidoException('Falta el campo "tipo"'),
      };
}

class Login extends Evento {
  final String usuario;

  const Login({required this.usuario});

  @override
  String get tipo => 'login';

  @override
  Map<String, Object?> toJson() => <String, Object?>{'tipo': tipo, 'usuario': usuario};

  factory Login.fromJson(Map<String, Object?> json) {
    final usuario = json['usuario'];
    if (usuario is! String || usuario.isEmpty) {
      throw const FormatoEventoInvalidoException('usuario inválido');
    }
    return Login(usuario: usuario);
  }
}

class Compra extends Evento {
  final String productoId;
  final int cantidad;

  const Compra({required this.productoId, required this.cantidad});

  @override
  String get tipo => 'compra';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
        'tipo': tipo,
        'productoId': productoId,
        'cantidad': cantidad,
      };

  factory Compra.fromJson(Map<String, Object?> json) {
    final productoId = json['productoId'];
    final cantidad = json['cantidad'];
    if (productoId is! String || productoId.isEmpty) {
      throw const FormatoEventoInvalidoException('productoId inválido');
    }
    if (cantidad is! int || cantidad <= 0) {
      throw const FormatoEventoInvalidoException('cantidad inválida');
    }
    return Compra(productoId: productoId, cantidad: cantidad);
  }
}

void main() {
  final eventos = <Evento>[
    const Login(usuario: 'ana'),
    const Compra(productoId: 'p1', cantidad: 2),
  ];

  for (final evento in eventos) {
    final texto = jsonEncode(evento.toJson());
    final mapa = jsonDecode(texto) as Map<String, Object?>;
    final reconstruido = Evento.fromJson(mapa);
    print('${evento.tipo} -> $texto -> ${reconstruido.runtimeType}');
  }

  try {
    Evento.fromJson(<String, Object?>{'tipo': 'compra', 'productoId': 'p1', 'cantidad': 0});
  } on FormatoEventoInvalidoException catch (error) {
    print('Error esperado: $error');
  }
}
