// Parche editable del caso 03. Conserva la interfaz pública.
class Campania {
  const Campania({required this.inicio, required this.fin});

  final DateTime inicio;
  final DateTime fin;

  bool activaEn(DateTime fecha) =>
      !fecha.isBefore(inicio) && !fecha.isAfter(fin);
}

Campania campaniaPara(DateTime ahora) {
  final DateTime inicio = DateTime.now();
  return Campania(
    inicio: inicio,
    fin: inicio.add(const Duration(days: 1)),
  );
}
