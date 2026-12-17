import 'dart:io';

import '../../verificacion_comun.dart';
import 'parche.dart' as parche;

Future<void> main() async {
  final Verificacion verificacion = Verificacion('EQ-01');
  await verificacion.leerRespuesta(Platform.script.resolve('./'));

  verificacion.comprobar('instancias equivalentes son iguales', () {
    return parche.Moneda('USD', 2) == parche.Moneda('USD', 2);
  });
  verificacion.comprobar('el código hash acompaña a la igualdad', () {
    return parche.Moneda('USD', 2).hashCode ==
        parche.Moneda('USD', 2).hashCode;
  });
  verificacion.comprobar('un conjunto conserva una sola instancia equivalente', () {
    final Set<parche.Moneda> conjunto = <parche.Moneda>{
      parche.Moneda('USD', 2),
      parche.Moneda('USD', 2),
    };
    return conjunto.length == 1;
  });

  verificacion.terminar('Caso 01');
}
