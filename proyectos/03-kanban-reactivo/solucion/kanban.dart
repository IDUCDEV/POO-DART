import 'package:dart_poo_lab/proyectos/kanban.dart';

void main() {
  final tablero = Tablero()
    ..agregarColumna(Columna(id: 'todo', titulo: 'Por hacer'))
    ..agregarColumna(Columna(id: 'doing', titulo: 'En curso'))
    ..agregarColumna(Columna(id: 'done', titulo: 'Hecho'));

  final historial = HistorialComandos();
  tablero.eventos.listen((evento) => print('Evento: ${evento.runtimeType}'));

  historial.ejecutar(
    const AgregarTarjeta(
      columnaId: 'todo',
      tarjeta: Tarjeta(id: 't1', titulo: 'Diseñar modelo'),
    ),
    tablero,
  );
  historial.ejecutar(
    MoverTarjeta(tarjetaId: 't1', destinoId: 'doing'),
    tablero,
  );

  print('t1 está en: ${tablero.columnaDe('t1')}');
  historial.deshacer(tablero);
  print('tras deshacer, t1 está en: ${tablero.columnaDe('t1')}');
  historial.rehacer(tablero);
  print('tras rehacer, t1 está en: ${tablero.columnaDe('t1')}');

  print('JSON: ${tablero.toJsonTexto()}');

  final recuperado = Tablero.desdeJsonTexto(tablero.toJsonTexto());
  print('Columnas recuperadas: ${recuperado.columnas.length}');

  tablero.cerrar();
}
