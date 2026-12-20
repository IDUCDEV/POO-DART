// Reto 06 - Mixins y Extensions
// Escribe aquí tu solución. Ejecútala con:
// dart run practicas/06-mixins-y-extensions/intento.dart

// 1) Base con id
class EntidadBase {
  final String id;
  EntidadBase(this.id);
}

// 2) Mixin Rastreable (solo sobre EntidadBase) que acumule eventos en historial
mixin Rastreable on EntidadBase {
  final List<String> historial = [];

  void registrarEvento(String evento) {
    // TODO: registra el evento (p. ej. incluyendo el id)
    throw UnimplementedError();
  }
}

// 3) Documento que use Rastreable y permita cambiar contenido registrando el cambio
class Documento extends EntidadBase with Rastreable {
  String titulo;
  String contenido;

  Documento({required String id, required this.titulo, required this.contenido})
      : super(id);

  void actualizarContenido(String nuevoContenido) {
    // TODO: actualizar contenido y registrar el cambio en el historial
    throw UnimplementedError();
  }
}

// 4) Extension sobre String: sinEspaciosExtra y aEtiqueta()
extension NormalizacionTexto on String {
  String get sinEspaciosExtra {
    // TODO: trim + colapsar espacios internos
    throw UnimplementedError();
  }

  String aEtiqueta() {
    // TODO: normalizado, minúsculas y con guiones
    throw UnimplementedError();
  }
}

void main() {
  final doc = Documento(
    id: 'doc-1',
    titulo: 'Guía POO',
    contenido: 'Borrador inicial',
  );

  doc.actualizarContenido('Versión revisada');
  doc.actualizarContenido('Versión final');

  final etiqueta = '  Dart   POO   Avanzado  '.aEtiqueta();

  print('Título: ${doc.titulo}');
  print('Contenido: ${doc.contenido}');
  print('Etiqueta: $etiqueta');
  print('Historial:');
  for (final evento in doc.historial) {
    print('- $evento');
  }
}
