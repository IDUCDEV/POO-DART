import 'package:dart_poo_lab/practicas/solucion_24_errores_invariantes.dart';

void main() {
  final registrar = RegistrarUsuario();
  final casos = <(String, int)>[
    ('ada@example.com', 36),
    ('sin-arroba', 36),
    ('ada@example.com', 200),
  ];

  for (final caso in casos) {
    final resultado = registrar.registrar(email: caso.$1, edad: caso.$2);
    final salida = switch (resultado) {
      Ok<Usuario>(:final valor) => 'OK -> $valor',
      Fallo<Usuario>(:final mensaje) => 'FALLO -> $mensaje',
    };
    print(salida);
  }

  final email = Email.parse('  GRACE@Example.COM ');
  print('email normalizado: ${switch (email) {
    Ok<Email>(:final valor) => valor,
    Fallo<Email>(:final mensaje) => mensaje,
  }}');
}
