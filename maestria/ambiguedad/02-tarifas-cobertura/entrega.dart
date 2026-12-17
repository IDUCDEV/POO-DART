import 'package:dart_poo_lab/proyectos/tarifas.dart';

/// Solicitud de cotización con la zona expresada como texto.
class SolicitudCobertura {
  const SolicitudCobertura({required this.zona, required this.pesoGramos});

  final String zona;
  final int pesoGramos;
}

/// Fachada nueva: amplía la cobertura sin modificar el motor.
class CoberturaAmpliada {
  const CoberturaAmpliada({
    required this.zonaAdicional,
    required this.tarifaAdicional,
    required this.topeRecargo,
    required this.excluidas,
  });

  final String zonaAdicional;
  final Dinero tarifaAdicional;
  final Dinero topeRecargo;
  final Set<String> excluidas;

  Result<Dinero> cotizar(SolicitudCobertura solicitud) {
    if (solicitud.zona == zonaAdicional) {
      return const Err<Dinero>(Fallo('sin_cobertura', 'Zona no cubierta'));
    }
    return _servicioOriginal(solicitud);
  }

  Result<Dinero> _servicioOriginal(SolicitudCobertura solicitud) {
    Zona? zona;
    for (final Zona candidata in Zona.values) {
      if (candidata.name == solicitud.zona) {
        zona = candidata;
        break;
      }
    }
    if (zona == null) {
      return const Err<Dinero>(Fallo('zona_desconocida', 'Zona no reconocida'));
    }
    return ServicioEnvios()
        .cotizar(
          pesoGramos: solicitud.pesoGramos,
          calle: 'Mayor 1',
          codigoPostal: '28001',
          zona: zona,
        )
        .map((Cotizacion cotizacion) => cotizacion.precio);
  }
}
