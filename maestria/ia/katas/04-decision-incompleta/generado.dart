import 'dart:io';

enum Estado {
  pendiente('Abierta'),
  aprobada('Aprobada'),
  rechazada(null);

  const Estado(this.etiquetaOpcional);

  final String? etiquetaOpcional;
}

class Regla {
  final Estado estado;

  const Regla(this.estado);

  String etiqueta() => estado.etiquetaOpcional ?? 'Sin criterio';
}

void main() {
  final String resultado = const Regla(Estado.rechazada).etiqueta();
  stdout.writeln('resultado: $resultado');
  stdout.writeln(
    resultado == 'Cerrada' ? 'Correcto' : 'Incorrecto: esperaba Cerrada',
  );
}
