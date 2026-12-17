// Solución de referencia del ejercicio 02. No se importa desde el verificador.
import 'package:dart_poo_lab/proyectos/tarifas.dart';

class SolicitudCobertura {
  const SolicitudCobertura({required this.zona, required this.pesoGramos});

  final String zona;
  final int pesoGramos;
}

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
    if (excluidas.contains(solicitud.zona)) {
      return const Err<Dinero>(
        Fallo('zona_excluida', 'La zona no está disponible'),
      );
    }
    if (solicitud.zona == zonaAdicional) {
      final Result<Peso> resultadoPeso = Peso.crear(solicitud.pesoGramos);
      if (resultadoPeso is Err<Peso>) {
        return Err<Dinero>(resultadoPeso.fallo);
      }
      final Peso peso = (resultadoPeso as Ok<Peso>).valor;
      final Dinero recargo =
          TarifaBase.estandar.porKilo * peso.kilosFacturables;
      final Dinero aplicado =
          recargo.centavos > topeRecargo.centavos ? topeRecargo : recargo;
      return Ok<Dinero>(tarifaAdicional + aplicado);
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
