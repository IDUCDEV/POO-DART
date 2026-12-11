abstract class Identificable {
  String get id;
}

mixin Auditable on Identificable {
  final List<String> logs = [];

  void registrar(String evento) {
    logs.add('[$id] $evento');
  }
}

class Usuario extends Identificable with Auditable {
  @override
  final String id;
  final String nombre;

  Usuario(this.id, this.nombre);

  void renombrar(String nuevoNombre) {
    registrar('Renombrado de $nombre a $nuevoNombre');
  }
}

class Pedido extends Identificable with Auditable {
  @override
  final String id;
  double total;

  Pedido(this.id, this.total);

  void aplicarDescuento(double porcentaje) {
    final descuento = total * (porcentaje / 100);
    total -= descuento;
    registrar('Descuento ${porcentaje.toStringAsFixed(0)}% (-$descuento)');
  }
}

extension StringSlugExtension on String {
  String toSlug() => toLowerCase().trim().replaceAll(RegExp(r'\s+'), '-');
}

void main() {
  final usuario = Usuario('u1', 'Ana');
  usuario.renombrar('Ana María');

  final pedido = Pedido('p1', 200);
  pedido.aplicarDescuento(10);

  print('Slug: ${"Hola Mundo Dart".toSlug()}');
  print('Logs usuario: ${usuario.logs}');
  print('Logs pedido: ${pedido.logs}');
  print('Total pedido: ${pedido.total}');
}
