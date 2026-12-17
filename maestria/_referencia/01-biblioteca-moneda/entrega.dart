// Solución de referencia del ejercicio 01. No se importa desde el verificador.
import 'package:dart_poo_lab/proyectos/biblioteca.dart';

class ResultadoMulta {
  const ResultadoMulta({required this.original, required this.convertida});

  final Dinero original;
  final Dinero convertida;
}

class MultasPorMoneda {
  const MultasPorMoneda({required this.tasa, required this.monedaDestino});

  final double tasa;
  final String monedaDestino;

  ResultadoMulta calcular(int diasRetraso, Dinero tarifaDiaria) {
    final Dinero original = const MultaLineal().calcular(diasRetraso, tarifaDiaria);
    final Dinero convertida = Dinero(
      (original.centavos * tasa).round(),
      monedaDestino,
    );
    return ResultadoMulta(original: original, convertida: convertida);
  }
}
