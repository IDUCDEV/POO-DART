import 'dart:io';

import 'tarifas.dart' as entrega;

void main() {
  final fallos = <String>[];

  void comprobar(String nombre, bool Function() prueba) {
    try {
      if (!prueba()) {
        fallos.add(nombre);
      }
    } catch (error) {
      fallos.add('$nombre -> $error');
    }
  }

  entrega.Peso peso(int gramos) => switch (entrega.Peso.crear(gramos)) {
        entrega.Ok<entrega.Peso>(:final valor) => valor,
        entrega.Err<entrega.Peso>() => throw StateError('peso inválido'),
      };

  entrega.Direccion direccion({entrega.Zona zona = entrega.Zona.centro}) =>
      switch (entrega.Direccion.crear(
        calle: 'Mayor 1',
        codigoPostal: '28001',
        zona: zona,
      )) {
        entrega.Ok<entrega.Direccion>(:final valor) => valor,
        entrega.Err<entrega.Direccion>() =>
          throw StateError('dirección inválida'),
      };

  entrega.Envio envio({
    int gramos = 2000,
    entrega.Zona zona = entrega.Zona.centro,
    bool express = false,
    bool asegurado = false,
  }) =>
      entrega.Envio(
        destino: direccion(zona: zona),
        peso: peso(gramos),
        express: express,
        asegurado: asegurado,
      );

  comprobar('Peso devuelve Err para valores fuera de rango', () {
    return entrega.Peso.crear(0).fallo?.codigo == 'peso_invalido' &&
        entrega.Peso.crear(50001).fallo?.codigo == 'peso_excesivo' &&
        entrega.Peso.crear(2000).esOk;
  });

  comprobar('Peso calcula kilos facturables', () {
    return peso(1500).kilosFacturables == 2 &&
        peso(2000).kilosFacturables == 2 &&
        peso(2001).kilosFacturables == 3;
  });

  comprobar('Direccion valida calle y código postal', () {
    return entrega.Direccion.crear(
              calle: ' ',
              codigoPostal: '28001',
              zona: entrega.Zona.centro,
            ).fallo?.codigo ==
            'calle_vacia' &&
        entrega.Direccion.crear(
              calle: 'Mayor',
              codigoPostal: '2800',
              zona: entrega.Zona.centro,
            ).fallo?.codigo ==
            'cp_invalido';
  });

  comprobar('Result transforma Ok y conserva Err', () {
    final doble = const entrega.Ok<int>(2).map((valor) => valor * 2);
    final error = const entrega.Err<int>(entrega.Fallo('x', 'fallo'))
        .map((valor) => valor * 2);
    return doble.getOrElse(0) == 4 &&
        error.fallo?.codigo == 'x' &&
        error.getOrElse(9) == 9;
  });

  comprobar('flatMap encadena y corta en el primer error', () {
    var llamadas = 0;
    entrega.Result<int> sumarUno(int valor) {
      llamadas++;
      return entrega.Ok<int>(valor + 1);
    }

    final ok = const entrega.Ok<int>(1).flatMap(sumarUno).flatMap(sumarUno);
    final err =
        const entrega.Err<int>(entrega.Fallo('x', 'fallo')).flatMap(sumarUno);
    return ok.getOrElse(0) == 3 && err.fallo?.codigo == 'x' && llamadas == 2;
  });

  comprobar('fold consume ambos caminos', () {
    final ok = const entrega.Ok<int>(2).fold(
      ok: (valor) => 'ok:$valor',
      err: (fallo) => 'err:${fallo.codigo}',
    );
    final err = const entrega.Err<int>(entrega.Fallo('x', 'fallo')).fold(
      ok: (valor) => 'ok:$valor',
      err: (fallo) => 'err:${fallo.codigo}',
    );
    return ok == 'ok:2' && err == 'err:x';
  });

  comprobar('las especificaciones se combinan', () {
    const ligero = entrega.PesoMaximo(2000);
    const nacional = entrega.ZonaPermitida(<entrega.Zona>{
      entrega.Zona.centro,
      entrega.Zona.norte,
    });
    return ligero.es(envio()) &&
        !ligero.es(envio(gramos: 2001)) &&
        nacional.es(envio(zona: entrega.Zona.norte)) &&
        !nacional.es(envio(zona: entrega.Zona.sur)) &&
        ligero.y(nacional).es(envio()) &&
        ligero.o(nacional).es(envio(zona: entrega.Zona.sur)) &&
        ligero.no().es(envio(gramos: 2001)) &&
        const entrega.EsExpress().es(envio(express: true));
  });

  comprobar('la tarifa base suma zona y kilos', () {
    const calculadora = entrega.CalculadoraTarifa();
    final centro = calculadora.calcular(envio());
    final norte = calculadora.calcular(envio(zona: entrega.Zona.norte));
    return centro is entrega.Ok<entrega.Dinero> &&
        centro.valor == const entrega.Dinero(645, 'EUR') &&
        norte is entrega.Ok<entrega.Dinero> &&
        norte.valor == const entrega.Dinero(745, 'EUR');
  });

  comprobar('express y decoradores enriquecen el precio', () {
    const express = entrega.CalculadoraTarifa();
    const conDecoradores = entrega.CalculadoraTarifa(
      decoradores: <entrega.DecoradorPrecio>[
        entrega.CombustibleDecorador(),
        entrega.SeguroDecorador(),
      ],
    );
    final conExpress = express.calcular(envio(express: true));
    final sinSeguro = conDecoradores.calcular(envio());
    final conSeguro = conDecoradores.calcular(envio(asegurado: true));
    return conExpress is entrega.Ok<entrega.Dinero> &&
        conExpress.valor == const entrega.Dinero(995, 'EUR') &&
        sinSeguro is entrega.Ok<entrega.Dinero> &&
        sinSeguro.valor == const entrega.Dinero(765, 'EUR') &&
        conSeguro is entrega.Ok<entrega.Dinero> &&
        conSeguro.valor == const entrega.Dinero(780, 'EUR');
  });

  comprobar('la cobertura devuelve Err sin lanzar', () {
    const calculadora = entrega.CalculadoraTarifa();
    final resultado =
        calculadora.calcular(envio(zona: entrega.Zona.internacional));
    return resultado.fallo?.codigo == 'fuera_cobertura';
  });

  comprobar('cotizar devuelve Ok con la cotización', () {
    const servicio = entrega.ServicioEnvios();
    final resultado = servicio.cotizar(
      pesoGramos: 2000,
      calle: 'Mayor 1',
      codigoPostal: '28001',
      zona: entrega.Zona.centro,
      express: true,
    );
    return resultado is entrega.Ok<entrega.Cotizacion> &&
        resultado.valor.precio == const entrega.Dinero(995, 'EUR') &&
        resultado.valor.destino.calle == 'Mayor 1';
  });

  comprobar('cotizar propaga fallos de validación', () {
    const servicio = entrega.ServicioEnvios();
    final pesoInvalido = servicio.cotizar(
      pesoGramos: 0,
      calle: 'Mayor 1',
      codigoPostal: '28001',
      zona: entrega.Zona.centro,
    );
    final calleVacia = servicio.cotizar(
      pesoGramos: 1000,
      calle: '',
      codigoPostal: '28001',
      zona: entrega.Zona.centro,
    );
    return pesoInvalido.fallo?.codigo == 'peso_invalido' &&
        calleVacia.fallo?.codigo == 'calle_vacia';
  });

  comprobar('el camino de validación no lanza excepciones', () {
    const servicio = entrega.ServicioEnvios();
    try {
      servicio.cotizar(
        pesoGramos: -1,
        calle: '',
        codigoPostal: 'x',
        zona: entrega.Zona.sur,
      );
      return true;
    } catch (_) {
      return false;
    }
  });

  if (fallos.isEmpty) {
    print('OK: proyecto 08 completo.');
    return;
  }

  print('FALLOS en el starter del proyecto 08:');
  for (final fallo in fallos) {
    print('- $fallo');
  }
  exitCode = 1;
}
