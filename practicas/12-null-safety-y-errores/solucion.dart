import 'package:dart_poo_lab/practicas/solucion_12_null_safety_errores.dart';

void main() {
  final usuario = crearUsuarioSeguro(
    nombre: '  Ana  ',
    edadTexto: ' 28 ',
    alias: '  AnaDev  ',
  );
  print('Usuario: ${usuario.nombre} / ${usuario.alias} / ${usuario.resumen}');

  try {
    crearUsuarioSeguro(nombre: '', edadTexto: '20');
  } on EntradaInvalidaException catch (e) {
    print('Error esperado: $e');
  }

  print('Alias por defecto: ${normalizarAlias(null)}');
}
