enum NivelPrioridad {
  baja(slaHoras: 72),
  media(slaHoras: 24),
  alta(slaHoras: 6);

  final int slaHoras;
  const NivelPrioridad({required this.slaHoras});

  bool get requiereSeguimiento => this != NivelPrioridad.baja;
}

typedef Pedido = ({String cliente, double monto, NivelPrioridad prioridad});

double recargoPorPrioridad(Pedido pedido) {
  final (:cliente, :monto, :prioridad) = pedido; // desestructuración
  // cliente se usa para validar dato mínimo; el cálculo depende de patrón.
  if (cliente.trim().isEmpty) return 0;

  return switch (prioridad) {
    NivelPrioridad.baja => 0,
    NivelPrioridad.media => monto * 0.05,
    NivelPrioridad.alta when monto > 100 => monto * 0.15,
    NivelPrioridad.alta => monto * 0.10,
  };
}

String etiquetaDespacho(Pedido pedido) => switch (pedido) {
      (cliente: final c, monto: final m, prioridad: NivelPrioridad.alta) =>
        'URGENTE:$c:${(m + recargoPorPrioridad(pedido)).toStringAsFixed(2)}',
      (cliente: final c, monto: final m, prioridad: final p) =>
        '${p.name.toUpperCase()}:$c:${(m + recargoPorPrioridad(pedido)).toStringAsFixed(2)}',
    };

({String cliente, double total, int slaHoras}) resumenPedido(Pedido pedido) {
  final total = pedido.monto + recargoPorPrioridad(pedido);
  return (cliente: pedido.cliente, total: total, slaHoras: pedido.prioridad.slaHoras);
}
