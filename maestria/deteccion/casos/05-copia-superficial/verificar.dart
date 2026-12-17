import 'dart:io';

import '../../verificacion_comun.dart';
import 'parche.dart' as parche;

Future<void> main() async {
  final Verificacion verificacion = Verificacion('COPIA-01');
  await verificacion.leerRespuesta(Platform.script.resolve('./'));

  verificacion.comprobar('copyWith cambia el texto sin alterar el original', () {
    final parche.Etiqueta original = parche.Etiqueta('a', <String>['x']);
    final parche.Etiqueta copia = original.copyWith(texto: 'b');
    return copia.texto == 'b' && original.texto == 'a';
  });
  verificacion.comprobar('la copia no comparte la lista con el original', () {
    final parche.Etiqueta original = parche.Etiqueta('a', <String>['x']);
    final parche.Etiqueta copia = original.copyWith(texto: 'b');
    copia.metadatos.add('y');
    return original.metadatos.length == 1 && copia.metadatos.length == 2;
  });

  verificacion.terminar('Caso 05');
}
