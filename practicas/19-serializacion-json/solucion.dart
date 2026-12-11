import 'package:dart_poo_lab/practicas/solucion_19_serializacion_json.dart';

void main() {
  final inicio = InicioSesion(
    usuario: 'ana',
    momento: DateTime.utc(2026, 1, 2, 3, 4, 5),
  );
  final compra = Compra(productoId: 'p1', cantidad: 2, totalCentavos: 2500);

  for (final evento in <Evento>[inicio, compra]) {
    final texto = evento.toJsonTexto();
    final reconstruido = Evento.desdeJsonTexto(texto);
    print('${evento.tipo}: $texto -> ${reconstruido.runtimeType}');
  }

  try {
    Evento.desdeJsonTexto('{"tipo":"compra","productoId":"p1","cantidad":0}');
  } on FormatoEventoInvalidoException catch (error) {
    print('Error controlado: $error');
  }
}
