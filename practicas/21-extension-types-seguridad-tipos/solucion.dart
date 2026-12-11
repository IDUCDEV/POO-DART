import 'package:dart_poo_lab/practicas/solucion_21_extension_types.dart';

void main() {
  final id = UserId.parse('  42  ');
  final email = Email.parse('  Ana@Example.COM ');

  print('id: ${id.value}');
  print('email normalizado: ${email.value}');
  print('dominio: ${email.dominio}');
  print(describirUsuario(id));

  try {
    UserId.parse('   ');
  } on ArgumentError catch (error) {
    print('Error esperado: ${error.message}');
  }

  try {
    Email.parse('sin-arroba');
  } on ArgumentError catch (error) {
    print('Error esperado: ${error.message}');
  }
}
