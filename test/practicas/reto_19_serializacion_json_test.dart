import 'package:dart_poo_lab/practicas/solucion_19_serializacion_json.dart';
import 'package:test/test.dart';

void main() {
  group('Reto 19 - Serialización JSON', () {
    test('round-trip de InicioSesion conserva tipo y campos', () {
      // Arrange
      final evento = InicioSesion(
        usuario: 'ana',
        momento: DateTime.utc(2026, 1, 2, 3, 4, 5),
      );

      // Act
      final texto = evento.toJsonTexto();
      final recuperado = Evento.desdeJsonTexto(texto);

      // Assert
      expect(texto, contains('"tipo":"inicio_sesion"'));
      expect(recuperado, isA<InicioSesion>());
      final inicio = recuperado as InicioSesion;
      expect(inicio.usuario, equals('ana'));
      expect(inicio.momento, equals(evento.momento));
      expect(inicio.tipo, equals('inicio_sesion'));
    });

    test('round-trip de Compra conserva tipo y campos', () {
      // Arrange
      const evento = Compra(
        productoId: 'p1',
        cantidad: 2,
        totalCentavos: 2500,
      );

      // Act
      final recuperado = Evento.desdeJsonTexto(evento.toJsonTexto());

      // Assert
      expect(recuperado, isA<Compra>());
      final compra = recuperado as Compra;
      expect(compra.productoId, equals('p1'));
      expect(compra.cantidad, equals(2));
      expect(compra.totalCentavos, equals(2500));
    });

    test('fromJson elige la subclase por el discriminador tipo', () {
      // Act
      final inicio = Evento.fromJson(<String, Object?>{
        'tipo': 'inicio_sesion',
        'usuario': 'ana',
        'momento': '2026-01-02T03:04:05.000Z',
      });
      final compra = Evento.fromJson(<String, Object?>{
        'tipo': 'compra',
        'productoId': 'p1',
        'cantidad': 1,
        'totalCentavos': 100,
      });

      // Assert
      expect(inicio, isA<InicioSesion>());
      expect(compra, isA<Compra>());
    });

    test('rechaza JSON malformado o que no sea un objeto', () {
      // Act & Assert
      expect(
        () => Evento.desdeJsonTexto('{'),
        throwsA(isA<FormatoEventoInvalidoException>()),
      );
      expect(
        () => Evento.desdeJsonTexto('[1, 2]'),
        throwsA(isA<FormatoEventoInvalidoException>()),
      );
    });

    test('rechaza tipo ausente o desconocido', () {
      // Act & Assert
      expect(
        () => Evento.desdeJsonTexto('{"usuario":"ana"}'),
        throwsA(isA<FormatoEventoInvalidoException>()),
      );
      expect(
        () => Evento.desdeJsonTexto('{"tipo":"desconocido"}'),
        throwsA(isA<FormatoEventoInvalidoException>()),
      );
    });

    test('rechaza campos inválidos y fechas inválidas', () {
      // Act & Assert
      expect(
        () => Evento.desdeJsonTexto(
          '{"tipo":"compra","productoId":"p1","cantidad":0,"totalCentavos":100}',
        ),
        throwsA(isA<FormatoEventoInvalidoException>()),
      );
      expect(
        () => Evento.desdeJsonTexto(
          '{"tipo":"inicio_sesion","usuario":"ana","momento":"no-es-fecha"}',
        ),
        throwsA(isA<FormatoEventoInvalidoException>()),
      );
    });
  });
}
