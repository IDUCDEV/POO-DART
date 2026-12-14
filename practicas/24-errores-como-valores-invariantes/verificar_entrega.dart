import 'dart:io';

import 'package:dart_poo_lab/practicas/solucion_24_errores_invariantes.dart'
    as base;

import 'entrega.dart' as entrega;

void main() {
  final fallos = <String>[];

  void comprobar(String nombre, bool Function() prueba) {
    try {
      if (!prueba()) {
        fallos.add(nombre);
      }
    } catch (error) {
      fallos.add('$nombre -> $error');
    }
  }

  comprobar('Email.parse normaliza un email válido', () {
    final resultado = entrega.Email.parse('  ADA@Example.COM ');
    return switch (resultado) {
      base.Ok<entrega.Email>(valor: final email) =>
        email.valor == 'ada@example.com',
      base.Fallo<entrega.Email>() => false,
    };
  });

  comprobar('Email.parse devuelve Fallo con un email inválido', () {
    final resultado = entrega.Email.parse('sin-arroba');
    return resultado is base.Fallo<entrega.Email>;
  });

  comprobar('Edad.parse acepta el rango válido', () {
    return entrega.Edad.parse(0) is base.Ok<entrega.Edad> &&
        entrega.Edad.parse(120) is base.Ok<entrega.Edad>;
  });

  comprobar('Edad.parse rechaza fuera de rango', () {
    return entrega.Edad.parse(-1) is base.Fallo<entrega.Edad> &&
        entrega.Edad.parse(121) is base.Fallo<entrega.Edad>;
  });

  comprobar('el registro válido produce Ok<Usuario>', () {
    final resultado = entrega.RegistroUsuario().registrar(
      email: 'ada@example.com',
      edad: 36,
    );
    return switch (resultado) {
      base.Ok<entrega.Usuario>(valor: final usuario) =>
        usuario.email.valor == 'ada@example.com' && usuario.edad.valor == 36,
      base.Fallo<entrega.Usuario>() => false,
    };
  });

  comprobar('el registro propaga el fallo del email', () {
    final resultado = entrega.RegistroUsuario().registrar(
      email: 'sin-arroba',
      edad: 36,
    );
    return resultado is base.Fallo<entrega.Usuario>;
  });

  comprobar('el registro propaga el fallo de la edad', () {
    final resultado = entrega.RegistroUsuario().registrar(
      email: 'ada@example.com',
      edad: 200,
    );
    return resultado is base.Fallo<entrega.Usuario>;
  });

  if (fallos.isEmpty) {
    print('OK: entrega 24 completa.');
    return;
  }

  print('FALLOS en la entrega 24:');
  for (final fallo in fallos) {
    print('- $fallo');
  }
  exitCode = 1;
}
