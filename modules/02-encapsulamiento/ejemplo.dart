class CuentaBancaria {
  final String titular;
  double _saldo; // estado privado (encapsulado)

  CuentaBancaria(this.titular, [double saldoInicial = 0]) : _saldo = saldoInicial;

  // Getter: expone lectura controlada
  double get saldo => _saldo;

  void depositar(double monto) {
    if (monto <= 0) {
      print('Deposito rechazado: el monto debe ser positivo.');
      return;
    }
    _saldo += monto;
    print('Deposito de \$$monto exitoso. Saldo: \$$_saldo');
  }

  bool retirar(double monto) {
    if (monto <= 0) {
      print('Retiro rechazado: el monto debe ser positivo.');
      return false;
    }
    if (monto > _saldo) {
      print('Retiro rechazado: fondos insuficientes (saldo: \$$_saldo).');
      return false;
    }
    _saldo -= monto;
    print('Retiro de \$$monto exitoso. Saldo: \$$_saldo');
    return true;
  }
}

void main() {
  final cuenta = CuentaBancaria('Ana', 100);

  print('Titular: ${cuenta.titular}');
  print('Saldo inicial (via getter): \$${cuenta.saldo}');

  cuenta.depositar(50);
  cuenta.depositar(-10); // invalido: protegido por encapsulamiento
  cuenta.retirar(30);
  cuenta.retirar(500); // invalido: no permite dejar saldo inconsistente

  // cuenta._saldo = 9999; // <- no se hace: el estado interno esta encapsulado
  print('Saldo final: \$${cuenta.saldo}');
}
