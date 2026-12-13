// Reto 02 - Encapsulamiento
// Solución completa según practicas/02-encapsulamiento/reto.md

class CajaFuerte {
  // Estado interno privado: solo se accede mediante los métodos.
  final String _codigo;
  final String _contenido;
  bool _abierta = false;

  CajaFuerte(this._codigo, this._contenido);

  bool get abierta => _abierta;

  // Getter controlado: el contenido solo se expone si la caja está abierta.
  String get contenido {
    if (!_abierta) {
      throw StateError('La caja fuerte está cerrada.');
    }
    return _contenido;
  }

  void abrir(String codigo) {
    if (codigo != _codigo) {
      // No se repite el código introducido en el mensaje (evita filtrarlo).
      throw ArgumentError('Código incorrecto.');
    }
    _abierta = true;
  }

  void cerrar() {
    _abierta = false;
  }
}

void main() {
  final caja = CajaFuerte('Nixtirau@123987', 'un millón de euros');

  // 1) Cerrada: el contenido no es accesible.
  try {
    print(caja.contenido);
  } on StateError catch (e) {
    print('Acceso denegado: ${e.message}');
  }

  // 2) Código incorrecto: rechazado sin abrir.
  try {
    caja.abrir('0000');
  } on ArgumentError catch (e) {
    print('Acceso denegado: ${e.message}');
  }

  // 3) Código correcto: acceso permitido.
  caja.abrir('Nixtirau@123987');
  print('Contenido: ${caja.contenido}');

  // 4) Cerrar: vuelve a estar protegida.
  caja.cerrar();
  try {
    print(caja.contenido);
  } on StateError catch (e) {
    print('Acceso denegado: ${e.message}');
  }
}
