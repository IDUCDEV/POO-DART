// Caso 03 — lee el código y decide qué defecto presenta.
// Identificadores posibles: EQ-01, LSP-01, RELOJ-01, STREAM-01,
// COPIA-01, CTOR-01, CAPA-01, NULL-01.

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

void main() {
  final DateTime fecha = DateTime(2000);
  final Campania campania = campaniaPara(fecha);
  print('activa el ${fecha.toIso8601String()}: ${campania.activaEn(fecha)}');
  print('activa al día siguiente: '
      '${campania.activaEn(fecha.add(const Duration(days: 1)))}');
  print('ambos deberían ser true');
}
