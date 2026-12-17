import 'dart:io';

import 'package:dart_poo_lab/proyectos/tarifas.dart';

import '../verificacion_comun.dart';
import 'entrega.dart' as entrega;

Future<void> main() async {
  final Uri base = Platform.script.resolve('./');
  final Directory raiz = Directory.fromUri(Platform.script.resolve('../../../'));
  final VerificacionAmbiguedad verificacion =
      VerificacionAmbiguedad('Ejercicio 02 — tarifas con cobertura nueva');

  verificacion.comprobarPreguntas(base);
  verificacion.comprobarAdr(base);
  final bool contrato = await verificacion.verificarContrato(
    raiz,
    'test/proyectos/proyecto_08_tarifas_test.dart',
  );
  if (!contrato) {
    verificacion.terminar();
  }

  const entrega.CoberturaAmpliada fachada = entrega.CoberturaAmpliada(
    zonaAdicional: 'islas',
    tarifaAdicional: Dinero(1200, 'EUR'),
    topeRecargo: Dinero(2000, 'EUR'),
    excluidas: <String>{'internacional'},
  );

  verificacion.comprobar('la zona nueva se cotiza con su tarifa base', () {
    return fachada.cotizar(
          const entrega.SolicitudCobertura(zona: 'islas', pesoGramos: 2000),
        ) ==
        const Ok<Dinero>(Dinero(1350, 'EUR'));
  });
  verificacion.comprobar('el recargo por peso respeta el tope', () {
    return fachada.cotizar(
          const entrega.SolicitudCobertura(zona: 'islas', pesoGramos: 50000),
        ) ==
        const Ok<Dinero>(Dinero(3200, 'EUR'));
  });
  verificacion.comprobar('la zona excluida se rechaza como dato', () {
    final Result<Dinero> resultado = fachada.cotizar(
      const entrega.SolicitudCobertura(
        zona: 'internacional',
        pesoGramos: 2000,
      ),
    );
    return resultado is Err<Dinero> &&
        resultado.fallo.codigo == 'zona_excluida';
  });
  verificacion.comprobar('las zonas conocidas siguen delegando', () {
    return fachada.cotizar(
          const entrega.SolicitudCobertura(zona: 'centro', pesoGramos: 2000),
        ) ==
        const Ok<Dinero>(Dinero(645, 'EUR'));
  });

  verificacion.terminar();
}
