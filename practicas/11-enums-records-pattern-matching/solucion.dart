import 'package:dart_poo_lab/practicas/solucion_11_enums_records_patterns.dart';

void main() {
  const pedidos = <Pedido>[
    (cliente: 'Ana', monto: 80, prioridad: NivelPrioridad.media),
    (cliente: 'Luis', monto: 150, prioridad: NivelPrioridad.alta),
    (cliente: 'Marta', monto: 50, prioridad: NivelPrioridad.baja),
  ];

  for (final pedido in pedidos) {
    final resumen = resumenPedido(pedido);
    print(etiquetaDespacho(pedido));
    print('  SLA: ${resumen.slaHoras}h / total: ${resumen.total}');
  }
}
