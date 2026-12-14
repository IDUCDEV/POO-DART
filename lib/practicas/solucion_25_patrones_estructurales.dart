abstract class Especificacion<T> {
  const Especificacion();

  bool esSatisfechaPor(T candidato);

  Especificacion<T> y(Especificacion<T> otra) => EspecificacionY<T>(this, otra);

  Especificacion<T> o(Especificacion<T> otra) => EspecificacionO<T>(this, otra);

  Especificacion<T> no() => EspecificacionNo<T>(this);
}

class EspecificacionY<T> extends Especificacion<T> {
  final Especificacion<T> _izquierda;
  final Especificacion<T> _derecha;

  const EspecificacionY(this._izquierda, this._derecha);

  @override
  bool esSatisfechaPor(T candidato) =>
      _izquierda.esSatisfechaPor(candidato) &&
      _derecha.esSatisfechaPor(candidato);
}

class EspecificacionO<T> extends Especificacion<T> {
  final Especificacion<T> _izquierda;
  final Especificacion<T> _derecha;

  const EspecificacionO(this._izquierda, this._derecha);

  @override
  bool esSatisfechaPor(T candidato) =>
      _izquierda.esSatisfechaPor(candidato) ||
      _derecha.esSatisfechaPor(candidato);
}

class EspecificacionNo<T> extends Especificacion<T> {
  final Especificacion<T> _interna;

  const EspecificacionNo(this._interna);

  @override
  bool esSatisfechaPor(T candidato) => !_interna.esSatisfechaPor(candidato);
}

class Pedido {
  final String id;
  final int totalCentavos;
  final bool express;

  const Pedido({
    required this.id,
    required this.totalCentavos,
    this.express = false,
  });
}

class PedidoMayorA extends Especificacion<Pedido> {
  final int umbral;

  const PedidoMayorA(this.umbral);

  @override
  bool esSatisfechaPor(Pedido candidato) => candidato.totalCentavos > umbral;
}

class PedidoExpress extends Especificacion<Pedido> {
  const PedidoExpress();

  @override
  bool esSatisfechaPor(Pedido candidato) => candidato.express;
}

abstract interface class RepositorioPedidos {
  Pedido? buscar(String id);

  void guardar(Pedido pedido);
}

class RepositorioPedidosEnMemoria implements RepositorioPedidos {
  final Map<String, Pedido> _datos = <String, Pedido>{};
  int consultas = 0;

  @override
  Pedido? buscar(String id) {
    consultas++;
    return _datos[id];
  }

  @override
  void guardar(Pedido pedido) => _datos[pedido.id] = pedido;
}

class RepositorioConCache implements RepositorioPedidos {
  final RepositorioPedidos _interno;
  final Map<String, Pedido?> _cache = <String, Pedido?>{};
  int aciertos = 0;
  int fallos = 0;

  RepositorioConCache(this._interno);

  @override
  Pedido? buscar(String id) {
    if (_cache.containsKey(id)) {
      aciertos++;
      return _cache[id];
    }
    fallos++;
    final pedido = _interno.buscar(id);
    _cache[id] = pedido;
    return pedido;
  }

  @override
  void guardar(Pedido pedido) {
    _cache.remove(pedido.id);
    _interno.guardar(pedido);
  }
}
