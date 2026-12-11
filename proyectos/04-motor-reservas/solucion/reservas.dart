import 'package:dart_poo_lab/proyectos/reservas.dart';

void main() {
  final motor = MotorReservas()
    ..registrarRecurso(
      const Recurso(
        id: 'c1',
        nombre: 'Cabaña del lago',
        precioNoche: Dinero(10000, 'EUR'),
      ),
    );

  final rango = RangoFechas(
    DateTime.utc(2026, 3, 10),
    DateTime.utc(2026, 3, 13),
  );
  print('Rango $rango, noches: ${rango.noches}');

  final reserva = motor.reservar('c1', rango, claveIdempotencia: 'k-1');
  print('Reserva ${reserva.id} por ${reserva.total}');

  final reintento = motor.reservar('c1', rango, claveIdempotencia: 'k-1');
  print('Reintento devuelve la misma reserva: ${reintento.id == reserva.id}');

  try {
    motor.reservar(
      'c1',
      RangoFechas(DateTime.utc(2026, 3, 12), DateTime.utc(2026, 3, 15)),
    );
  } on NoDisponibleException catch (error) {
    print('Solapamiento rechazado: $error');
  }

  final reembolso = motor.cancelar(reserva.id, ahora: DateTime.utc(2026, 3, 1));
  print('Reembolso: $reembolso');
  print('¿Disponible de nuevo? ${motor.estaDisponible('c1', rango)}');
  print('JSON: ${reserva.toJson()}');
}
