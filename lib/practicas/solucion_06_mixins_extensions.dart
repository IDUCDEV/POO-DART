abstract class EntidadBase {
  final String id;

  EntidadBase(this.id);
}

mixin Rastreable on EntidadBase {
  final List<String> historial = [];

  void registrarEvento(String evento) {
    historial.add('[$id] $evento');
  }
}

class Documento extends EntidadBase with Rastreable {
  String titulo;
  String contenido;

  Documento({
    required String id,
    required this.titulo,
    required this.contenido,
  }) : super(id) {
    registrarEvento('Documento creado');
  }

  void actualizarContenido(String nuevoContenido) {
    final anterior = contenido;
    contenido = nuevoContenido;
    registrarEvento('Contenido actualizado: "$anterior" -> "$nuevoContenido"');
  }
}

extension NormalizacionTexto on String {
  String get sinEspaciosExtra => trim().replaceAll(RegExp(r'\s+'), ' ');

  String aEtiqueta() => sinEspaciosExtra.toLowerCase().replaceAll(' ', '-');
}
