abstract class MetodoPago {
  final String nombre;

  MetodoPago(this.nombre);

  bool validar();

  String procesar(double monto) {
    if (!validar()) return 'Pago rechazado por validación ($nombre)';
    return 'Pago de \$$monto procesado con $nombre';
  }
}

// Interfaz implícita: se implementa su contrato.
class Reembolsable {
  String reembolsar(double monto) => 'Reembolso base de \$$monto';
}

class TarjetaCredito extends MetodoPago implements Reembolsable {
  final String numero;

  TarjetaCredito(this.numero) : super('Tarjeta de crédito');

  @override
  bool validar() => numero.length >= 12;

  @override
  String reembolsar(double monto) => 'Reembolso a tarjeta por \$$monto';
}

class BilleteraDigital extends MetodoPago {
  final double saldo;

  BilleteraDigital(this.saldo) : super('Billetera digital');

  @override
  bool validar() => saldo >= 0;
}

sealed class ResultadoPago {
  const ResultadoPago();
}

class PagoExitoso extends ResultadoPago {
  final String detalle;
  const PagoExitoso(this.detalle);
}

class PagoFallido extends ResultadoPago {
  final String motivo;
  const PagoFallido(this.motivo);
}

ResultadoPago ejecutarPago(MetodoPago metodo, double monto) {
  final mensaje = metodo.procesar(monto);
  if (mensaje.startsWith('Pago rechazado')) return PagoFallido(mensaje);
  return PagoExitoso(mensaje);
}

String describir(ResultadoPago resultado) => switch (resultado) {
      PagoExitoso(detalle: final d) => 'OK: $d',
      PagoFallido(motivo: final m) => 'ERROR: $m',
    };

void main() {
  final tarjeta = TarjetaCredito('123456789012');
  final billetera = BilleteraDigital(50);

  print(describir(ejecutarPago(tarjeta, 120)));
  print(tarjeta.reembolsar(20));
  print(describir(ejecutarPago(billetera, 10)));
}
