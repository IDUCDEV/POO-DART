import 'package:dart_poo_lab/proyectos/kanban.dart';
import 'package:test/test.dart';

Tablero tableroConColumnas() {
  final tablero = Tablero()
    ..agregarColumna(Columna(id: 'todo', titulo: 'Por hacer'))
    ..agregarColumna(Columna(id: 'doing', titulo: 'En curso'))
    ..agregarColumna(Columna(id: 'done', titulo: 'Hecho'));
  return tablero;
}

void main() {
  group('Proyecto 03 - Kanban reactivo', () {
    test('agrega tarjetas y localiza su columna', () {
      // Arrange
      final tablero = tableroConColumnas();
      const tarjeta = Tarjeta(id: 't1', titulo: 'Diseñar');

      // Act
      tablero.agregarTarjeta('todo', tarjeta);

      // Assert
      expect(tablero.columnaDe('t1'), equals('todo'));
      expect(tablero.tarjeta('t1'), equals(tarjeta));
      expect(tablero.columna('todo').cantidad, equals(1));
    });

    test('AgregarTarjeta se puede deshacer y rehacer', () {
      // Arrange
      final tablero = tableroConColumnas();
      final historial = HistorialComandos();
      const tarjeta = Tarjeta(id: 't1', titulo: 'Diseñar');

      // Act
      historial.ejecutar(
        const AgregarTarjeta(columnaId: 'todo', tarjeta: tarjeta),
        tablero,
      );
      final trasEjecutar = tablero.tarjeta('t1');
      historial.deshacer(tablero);
      final trasDeshacer = tablero.tarjeta('t1');
      historial.rehacer(tablero);

      // Assert
      expect(trasEjecutar, equals(tarjeta));
      expect(trasDeshacer, isNull);
      expect(tablero.tarjeta('t1'), equals(tarjeta));
      expect(historial.puedeDeshacer, isTrue);
    });

    test('MoverTarjeta se deshace volviendo al origen', () {
      // Arrange
      final tablero = tableroConColumnas()
        ..agregarTarjeta('todo', const Tarjeta(id: 't1', titulo: 'Diseñar'));
      final historial = HistorialComandos();

      // Act
      historial.ejecutar(
        MoverTarjeta(tarjetaId: 't1', destinoId: 'doing'),
        tablero,
      );
      final trasMover = tablero.columnaDe('t1');
      historial.deshacer(tablero);

      // Assert
      expect(trasMover, equals('doing'));
      expect(tablero.columnaDe('t1'), equals('todo'));
    });

    test('EliminarTarjeta se deshace restaurando posición y contenido', () {
      // Arrange
      final tablero = tableroConColumnas()
        ..agregarTarjeta('todo', const Tarjeta(id: 't1', titulo: 'Uno'))
        ..agregarTarjeta('todo', const Tarjeta(id: 't2', titulo: 'Dos'))
        ..agregarTarjeta('todo', const Tarjeta(id: 't3', titulo: 'Tres'));
      final historial = HistorialComandos();

      // Act
      historial.ejecutar(EliminarTarjeta('t2'), tablero);
      final trasEliminar =
          tablero.columna('todo').tarjetas.map((t) => t.id).toList();
      historial.deshacer(tablero);

      // Assert
      expect(trasEliminar, equals(<String>['t1', 't3']));
      expect(
        tablero.columna('todo').tarjetas.map((t) => t.id).toList(),
        equals(<String>['t1', 't2', 't3']),
      );
      expect(tablero.tarjeta('t2')?.titulo, equals('Dos'));
    });

    test('un comando nuevo limpia la pila de rehacer', () {
      // Arrange
      final tablero = tableroConColumnas();
      final historial = HistorialComandos();
      historial.ejecutar(
        const AgregarTarjeta(
          columnaId: 'todo',
          tarjeta: Tarjeta(id: 't1', titulo: 'Uno'),
        ),
        tablero,
      );
      historial.deshacer(tablero);
      expect(historial.puedeRehacer, isTrue);

      // Act
      historial.ejecutar(
        const AgregarTarjeta(
          columnaId: 'todo',
          tarjeta: Tarjeta(id: 't2', titulo: 'Dos'),
        ),
        tablero,
      );

      // Assert
      expect(historial.puedeRehacer, isFalse);
      expect(tablero.columna('todo').cantidad, equals(1));
    });

    test('publica eventos al agregar, mover y eliminar', () async {
      // Arrange
      final tablero = tableroConColumnas();
      final historial = HistorialComandos();
      final eventos = <EventoTablero>[];
      final suscripcion = tablero.eventos.listen(eventos.add);

      // Act
      historial.ejecutar(
        const AgregarTarjeta(
          columnaId: 'todo',
          tarjeta: Tarjeta(id: 't1', titulo: 'Uno'),
        ),
        tablero,
      );
      historial.ejecutar(
        MoverTarjeta(tarjetaId: 't1', destinoId: 'doing'),
        tablero,
      );
      historial.ejecutar(EliminarTarjeta('t1'), tablero);
      await pumpEventQueue();

      // Assert
      expect(eventos, hasLength(3));
      expect(eventos[0], isA<TarjetaAgregada>());
      expect(eventos[1], isA<TarjetaMovida>());
      expect(eventos[2], isA<TarjetaEliminada>());
      await suscripcion.cancel();
      await tablero.cerrar();
    });

    test('serializa el tablero y lo reconstruye con JSON', () {
      // Arrange
      final tablero = tableroConColumnas()
        ..agregarTarjeta('todo', const Tarjeta(id: 't1', titulo: 'Uno'))
        ..agregarTarjeta('todo', const Tarjeta(id: 't2', titulo: 'Dos'));

      // Act
      final recuperado = Tablero.desdeJsonTexto(tablero.toJsonTexto());

      // Assert
      expect(recuperado.columnas, hasLength(3));
      expect(
        recuperado.columna('todo').tarjetas.map((t) => t.titulo).toList(),
        equals(<String>['Uno', 'Dos']),
      );
    });

    test('rechaza JSON de tablero inválido', () {
      // Act & Assert
      expect(
        () => Tablero.desdeJsonTexto('[]'),
        throwsA(isA<FormatException>()),
      );
      expect(
        () => Tablero.desdeJsonTexto('{"columnas":"no"}'),
        throwsA(isA<FormatException>()),
      );
    });
  });
}
