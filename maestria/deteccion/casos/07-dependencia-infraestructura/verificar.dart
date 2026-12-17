import 'dart:io';

import '../../verificacion_comun.dart';
import 'parche.dart' as parche;

Future<void> main() async {
  final Verificacion verificacion = Verificacion('CAPA-01');
  await verificacion.leerRespuesta(Platform.script.resolve('./'));

  verificacion.comprobar('el dominio no importa dart:io', () {
    final File codigo = File.fromUri(Platform.script.resolve('parche.dart'));
    return !RegExp(r"^\s*import\s+'dart:io'").hasMatch(codigo.readAsStringSync());
  });
  verificacion.comprobar('el cálculo recibe el porcentaje como dato', () {
    final parche.Tarifa tarifa = parche.Tarifa(0.1);
    return (tarifa.aplicar(100) - 110).abs() < 0.000001;
  });

  verificacion.terminar('Caso 07');
}
