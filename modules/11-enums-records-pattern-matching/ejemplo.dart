enum EstadoPedido {
  pendiente(prioridad: 2),
  enviado(prioridad: 1),
  entregado(prioridad: 0);

  final int prioridad;
  const EstadoPedido({required this.prioridad});

  bool get esFinal => this == EstadoPedido.entregado;
}

typedef ResumenPedido = ({
  String cliente,
  double subtotal,
  double impuesto,
  EstadoPedido estado,
});

double calcularTotal(({double subtotal, double impuesto}) montos) {
  final (:subtotal, :impuesto) = montos;
  return subtotal + impuesto;
}

String describir(ResumenPedido pedido) => switch (pedido) {
      (cliente: final c, estado: EstadoPedido.pendiente, subtotal: final double s, impuesto: _)
          when s > 100 =>
        '$c: pendiente (alto valor)',
      (cliente: final c, estado: final e, subtotal: final s, impuesto: final i) =>
        '$c: ${e.name} - total ${calcularTotal((subtotal: s, impuesto: i))}',
    };

void main() {
  final pedido = (
    cliente: 'Ana',
    subtotal: 120.0,
    impuesto: 12.0,
    estado: EstadoPedido.pendiente,
  );
  print(describir(pedido));
  print('Prioridad: ${pedido.estado.prioridad}');
  print('Es final: ${pedido.estado.esFinal}');
}
