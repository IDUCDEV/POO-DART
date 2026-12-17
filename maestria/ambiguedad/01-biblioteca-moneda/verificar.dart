import 'dart:io';

import 'package:dart_poo_lab/proyectos/biblioteca.dart';

import '../verificacion_comun.dart';
import 'entrega.dart' as entrega;

Future<void> main() async {
  final Uri base = Platform.script.resolve('./');
  final Directory raiz = Directory.fromUri(Platform.script.resolve('../../../'));
  final VerificacionAmbiguedad verificacion =
      VerificacionAmbiguedad('Ejercicio 01 — biblioteca con monedas');

  verificacion.comprobarPreguntas(base);
  verificacion.comprobarAdr(base);
  final bool contrato = await verificacion.verificarContrato(
    raiz,
    'test/proyectos/proyecto_01_biblioteca_test.dart',
  );
  if (!contrato) {
    verificacion.terminar();
  }

  const entrega.MultasPorMoneda fachada = entrega.MultasPorMoneda(
    tasa: 1.115,
    monedaDestino: 'USD',
  );

  verificacion.comprobar('el importe original en EUR se conserva', () {
    return fachada.calcular(3, const Dinero(50, 'EUR')).original ==
        const Dinero(150, 'EUR');
  });
  verificacion.comprobar('la conversión aplica la tasa a los centavos', () {
    return fachada.calcular(3, const Dinero(50, 'EUR')).convertida ==
        const Dinero(167, 'USD');
  });
  verificacion.comprobar('la conversión redondea al centavo más cercano', () {
    return fachada.calcular(1, const Dinero(45, 'EUR')).convertida ==
        const Dinero(50, 'USD');
  });

  verificacion.terminar();
}
