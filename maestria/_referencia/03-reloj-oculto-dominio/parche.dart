// Solución de referencia del caso 03. No se importa desde el caso ni el verificador.
class Campania {
  const Campania({required this.inicio, required this.fin});

  final DateTime inicio;
  final DateTime fin;

  bool activaEn(DateTime fecha) =>
      !fecha.isBefore(inicio) && !fecha.isAfter(fin);
}

Campania campaniaPara(DateTime ahora) {
  return Campania(
    inicio: ahora,
    fin: ahora.add(const Duration(days: 1)),
  );
}
