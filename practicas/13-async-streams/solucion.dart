import 'package:dart_poo_lab/practicas/solucion_13_async_streams.dart';

Future<void> main() async {
  try {
    final duplicado = await duplicarAsync('21');
    print('Duplicado: $duplicado');
  } on EntradaNumeroInvalidaException catch (e) {
    print('Error: $e');
  }

  await for (final n in cuentaRegresiva(3)) {
    print('Cuenta: $n');
  }
}
