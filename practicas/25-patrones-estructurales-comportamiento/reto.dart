import 'package:dart_poo_lab/practicas/solucion_25_patrones_estructurales.dart'
    as base;

/// Reto 25 - Patrones estructurales y de comportamiento
///
/// Completa los TODO. Al terminar, ejecuta:
/// `dart run practicas/25-patrones-estructurales-comportamiento/verificar_reto.dart`
class PedidoMayorA extends base.Especificacion<base.Pedido> {
  final int umbral;

  const PedidoMayorA(this.umbral);

  @override
  bool esSatisfechaPor(base.Pedido candidato) {
    throw UnimplementedError('Compara el total con el umbral');
  }
}

class PedidoExpress extends base.Especificacion<base.Pedido> {
  const PedidoExpress();

  @override
  bool esSatisfechaPor(base.Pedido candidato) {
    throw UnimplementedError('Devuelve si el pedido es express');
  }
}

class RepositorioConCache implements base.RepositorioPedidos {
  RepositorioConCache(base.RepositorioPedidos interno) {
    throw UnimplementedError(
        'Guarda el repositorio interno y prepara la caché');
  }

  @override
  base.Pedido? buscar(String id) {
    throw UnimplementedError('Devuelve de caché o consulta al interno una vez');
  }

  @override
  void guardar(base.Pedido pedido) {
    throw UnimplementedError('Invalida la caché del id y delega en el interno');
  }
}
