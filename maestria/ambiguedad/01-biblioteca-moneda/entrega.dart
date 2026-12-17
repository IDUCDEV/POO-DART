import 'package:dart_poo_lab/proyectos/biblioteca.dart';

/// Resultado de una multa con su importe original y su equivalente.
class ResultadoMulta {
  const ResultadoMulta({required this.original, required this.convertida});

  final Dinero original;
  final Dinero convertida;
}

/// Fachada nueva: calcula la multa y la expone en dos monedas.
class MultasPorMoneda {
  const MultasPorMoneda({required this.tasa, required this.monedaDestino});

  final double tasa;
  final String monedaDestino;

  ResultadoMulta calcular(int diasRetraso, Dinero tarifaDiaria) {
    final Dinero base = const MultaLineal().calcular(diasRetraso, tarifaDiaria);
    return ResultadoMulta(original: base, convertida: base);
  }
}
