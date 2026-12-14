class Pedido {
  final String id;
  final int totalCentavos;
  final DateTime creadoEn;

  const Pedido({
    required this.id,
    required this.totalCentavos,
    required this.creadoEn,
  });

  @override
  String toString() => 'Pedido($id, $totalCentavos centavos)';
}

abstract interface class Reloj {
  DateTime ahora();
}

class RelojFijo implements Reloj {
  final DateTime momento;

  const RelojFijo(this.momento);

  @override
  DateTime ahora() => momento;
}

abstract interface class RepositorioPedidos {
  void guardar(Pedido pedido);

  Pedido? buscar(String id);

  List<Pedido> todos();
}

class RepositorioPedidosEnMemoria implements RepositorioPedidos {
  final Map<String, Pedido> _datos = <String, Pedido>{};

  @override
  void guardar(Pedido pedido) => _datos[pedido.id] = pedido;

  @override
  Pedido? buscar(String id) => _datos[id];

  @override
  List<Pedido> todos() => List<Pedido>.unmodifiable(_datos.values);
}

abstract interface class Notificador {
  void enviar(String mensaje);
}

class NotificadorCaptura implements Notificador {
  final List<String> mensajes = <String>[];

  @override
  void enviar(String mensaje) => mensajes.add(mensaje);
}

class ServicioPedidos {
  final Reloj _reloj;
  final RepositorioPedidos _repositorio;
  final Notificador _notificador;

  const ServicioPedidos(this._reloj, this._repositorio, this._notificador);

  Pedido crear({required String id, required int totalCentavos}) {
    if (totalCentavos <= 0) {
      throw ArgumentError.value(
        totalCentavos,
        'totalCentavos',
        'debe ser mayor que cero',
      );
    }
    final pedido = Pedido(
      id: id,
      totalCentavos: totalCentavos,
      creadoEn: _reloj.ahora(),
    );
    _repositorio.guardar(pedido);
    _notificador.enviar('Pedido $id creado por $totalCentavos centavos');
    return pedido;
  }

  int totalDelDia() {
    final hoy = _reloj.ahora();
    return _repositorio
        .todos()
        .where(
          (pedido) =>
              pedido.creadoEn.year == hoy.year &&
              pedido.creadoEn.month == hoy.month &&
              pedido.creadoEn.day == hoy.day,
        )
        .fold<int>(0, (total, pedido) => total + pedido.totalCentavos);
  }
}
