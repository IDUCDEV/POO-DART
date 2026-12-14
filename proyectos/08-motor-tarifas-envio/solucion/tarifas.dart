import 'package:dart_poo_lab/proyectos/tarifas.dart';

void main() {
  const servicio = ServicioEnvios(
    calculadora: CalculadoraTarifa(
      cobertura: ZonaPermitida(<Zona>{Zona.centro, Zona.norte, Zona.sur}),
      decoradores: <DecoradorPrecio>[
        CombustibleDecorador(),
        SeguroDecorador(),
      ],
    ),
  );

  void mostrar(String etiqueta, Result<Cotizacion> resultado) {
    final texto = resultado.fold(
      ok: (cotizacion) => cotizacion.toString(),
      err: (fallo) => 'fallo ${fallo.codigo} (${fallo.campo ?? 'general'})',
    );
    print('$etiqueta: $texto');
  }

  mostrar(
    'Centro 2 kg',
    servicio.cotizar(
      pesoGramos: 2000,
      calle: 'Mayor 1',
      codigoPostal: '28001',
      zona: Zona.centro,
    ),
  );
  mostrar(
    'Express asegurado',
    servicio.cotizar(
      pesoGramos: 1500,
      calle: 'Sol 4',
      codigoPostal: '28002',
      zona: Zona.centro,
      express: true,
      asegurado: true,
    ),
  );
  mostrar(
    'Peso inválido',
    servicio.cotizar(
      pesoGramos: 0,
      calle: 'Mayor 1',
      codigoPostal: '28001',
      zona: Zona.centro,
    ),
  );
  mostrar(
    'Código postal inválido',
    servicio.cotizar(
      pesoGramos: 1000,
      calle: 'Mayor 1',
      codigoPostal: '2800',
      zona: Zona.centro,
    ),
  );
  mostrar(
    'Internacional',
    servicio.cotizar(
      pesoGramos: 1000,
      calle: 'Rue 1',
      codigoPostal: '75001',
      zona: Zona.internacional,
    ),
  );

  final regla = const PesoMaximo(2000).y(
    const ZonaPermitida(<Zona>{Zona.centro, Zona.norte}),
  );
  final envio = Envio(
    destino: _direccion(Zona.centro),
    peso: _peso(2000),
  );
  print('¿Cumple la regla un envío de 2 kg al centro? ${regla.es(envio)}');
}

Peso _peso(int gramos) => switch (Peso.crear(gramos)) {
      Ok<Peso>(:final valor) => valor,
      Err<Peso>() => throw StateError('peso inválido en la demo'),
    };

Direccion _direccion(Zona zona) => switch (Direccion.crear(
      calle: 'Mayor 1',
      codigoPostal: '28001',
      zona: zona,
    )) {
      Ok<Direccion>(:final valor) => valor,
      Err<Direccion>() => throw StateError('dirección inválida en la demo'),
    };
