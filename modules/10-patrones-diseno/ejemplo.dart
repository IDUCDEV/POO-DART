abstract class Transporte {
  String entregar(String destino);
}

class Bicicleta implements Transporte {
  @override
  String entregar(String destino) => 'Entrega en bici a $destino';
}

class Camion implements Transporte {
  @override
  String entregar(String destino) => 'Entrega en camión a $destino';
}

class TransporteFactory {
  static Transporte crear(String tipo) => switch (tipo) {
        'bici' => Bicicleta(),
        'camion' => Camion(),
        _ => throw ArgumentError('Tipo no soportado: $tipo'),
      };
}

abstract class EstrategiaPrecio {
  double calcular(double base);
}

class PrecioNormal implements EstrategiaPrecio {
  @override
  double calcular(double base) => base;
}

class PrecioExpress implements EstrategiaPrecio {
  @override
  double calcular(double base) => base * 1.5;
}

class CalculadoraEnvio {
  EstrategiaPrecio estrategia;
  CalculadoraEnvio(this.estrategia);
  double total(double base) => estrategia.calcular(base);
}

abstract class Observador {
  void actualizar(String mensaje);
}

class ConsolaObservador implements Observador {
  @override
  void actualizar(String mensaje) => print('[OBS] $mensaje');
}

class CentroEventos {
  final List<Observador> _obs = [];
  void suscribir(Observador o) => _obs.add(o);
  void notificar(String msg) {
    for (final o in _obs) {
      o.actualizar(msg);
    }
  }
}

void main() {
  final transporte = TransporteFactory.crear('bici');
  print(transporte.entregar('Centro'));

  final calc = CalculadoraEnvio(PrecioExpress());
  print('Total express: ${calc.total(10)}');

  final centro = CentroEventos()..suscribir(ConsolaObservador());
  centro.notificar('Pedido despachado');
}
