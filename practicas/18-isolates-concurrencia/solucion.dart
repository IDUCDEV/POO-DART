import 'package:dart_poo_lab/practicas/solucion_18_isolates_concurrencia.dart';

Future<void> main() async {
  final totalPrimos = await contarPrimos(1000);
  print('primos <= 1000: $totalPrimos');

  final suma = await procesarEnIsolate(<int>[1, 2, 3, 4, 5]);
  print('suma calculada en isolate: $suma');
}
