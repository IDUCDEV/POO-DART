import 'package:dart_poo_lab/proyectos/capstone.dart';

void main() {
  final banco = ServicioBancario(
    reloj: RelojFijo(DateTime.utc(2026, 1, 1)),
    comision: const ComisionPorcentaje(2),
  );

  banco
    ..registrarCuenta(
      Cuenta(
        id: const CuentaId('ana'),
        titular: 'Ana',
        saldoInicial: const Dinero(10000, 'EUR'),
      ),
    )
    ..registrarCuenta(Cuenta(id: const CuentaId('luis'), titular: 'Luis'));

  banco.depositar(const CuentaId('luis'), const Dinero(5000, 'EUR'));

  final transferencia = banco.transferir(
    const CuentaId('ana'),
    const CuentaId('luis'),
    const Dinero(2000, 'EUR'),
    claveIdempotencia: 'tr-1',
  );
  final reintento = banco.transferir(
    const CuentaId('ana'),
    const CuentaId('luis'),
    const Dinero(2000, 'EUR'),
    claveIdempotencia: 'tr-1',
  );

  print('Comisión: ${transferencia.comision}');
  print('¿Reintento es la misma transferencia? '
      '${reintento.id == transferencia.id}');
  print('Saldo Ana: ${banco.cuenta(const CuentaId('ana')).saldo}');
  print('Saldo Luis: ${banco.cuenta(const CuentaId('luis')).saldo}');
  print(
      'Historial de Ana: ${banco.historialDe(const CuentaId('ana')).length} movimientos');

  final json = transferencia.toJson();
  print('JSON: $json');
  final recuperada = Movimiento.fromJson(json);
  print('Recuperada: ${recuperada.tipo} ${recuperada.monto}');

  final bloqueada = banco.cuenta(const CuentaId('luis'));
  bloqueada.bloquear();
  try {
    bloqueada.depositar(const Dinero(100, 'EUR'));
  } on CuentaNoOperativaException catch (error) {
    print('Cuenta bloqueada: $error');
  }
}
