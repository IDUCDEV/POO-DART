import 'package:dart_poo_lab/practicas/solucion_22_di_composicion.dart' as base;

/// Reto 22 - Inyección de dependencias y composición
///
/// Completa los TODO. Al terminar, ejecuta:
/// `dart run practicas/22-inyeccion-dependencias-composicion/verificar_reto.dart`
class ServicioPedidos {
  ServicioPedidos(
    base.Reloj reloj,
    base.RepositorioPedidos repositorio,
    base.Notificador notificador,
  ) {
    throw UnimplementedError('Inyecta y guarda las tres dependencias');
  }

  base.Pedido crear({required String id, required int totalCentavos}) {
    throw UnimplementedError('Crea, guarda y notifica el pedido');
  }

  int totalDelDia() {
    throw UnimplementedError('Suma los pedidos del día del reloj');
  }
}
