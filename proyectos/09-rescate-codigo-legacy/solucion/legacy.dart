import 'package:dart_poo_lab/proyectos/rescate_legacy.dart';

void main() {
  final motor = MotorFacturacionRefactorizado(
    reloj: RelojFijo(DateTime.utc(2026, 4, 1)),
  );

  final ana = const Cliente(id: 'c1', nombre: 'Ana', tipo: TipoCliente.vip);
  final luis = const Cliente(id: 'c2', nombre: 'Luis');

  final primera = motor.emitir(
    cliente: ana,
    lineas: const <LineaFactura>[
      LineaFactura(
        descripcion: 'Suscripción anual',
        cantidad: 1,
        precioUnitario: Dinero(12000, 'EUR'),
      ),
      LineaFactura(
        descripcion: 'Soporte prioritario',
        cantidad: 2,
        precioUnitario: Dinero(2500, 'EUR'),
      ),
    ],
  );
  print(primera);

  final segunda = motor.emitir(
    cliente: luis,
    lineas: const <LineaFactura>[
      LineaFactura(
        descripcion: 'Curso',
        cantidad: 3,
        precioUnitario: Dinero(333, 'EUR'),
      ),
    ],
  );
  print(segunda);

  print('Búsqueda: ${motor.buscar(primera.numero)}');
  print('Búsqueda inexistente: ${motor.buscar('FAC-0000-1')}');

  try {
    motor.emitir(cliente: luis, lineas: const <LineaFactura>[]);
  } on FacturaException catch (error) {
    print('Entrada inválida: $error');
  }
}
