# Rúbrica — Proyecto 03: Kanban reactivo

## Modelo y colecciones (25)

- [ ] `Tablero`, `Columna` y `Tarjeta` modelan el dominio (10)
- [ ] `Columna` preserva el orden y expone tarjetas inmutables (10)
- [ ] Se localiza la columna/posición de una tarjeta (5)

## Command y undo/redo (30)

- [ ] `Comando` es una interfaz con `ejecutar`/`deshacer` (10)
- [ ] `AgregarTarjeta`, `MoverTarjeta` y `EliminarTarjeta` son reversibles (10)
- [ ] `HistorialComandos` implementa deshacer y rehacer (10)

## Streams / Observer (15)

- [ ] El tablero emite eventos por un `StreamController.broadcast` (10)
- [ ] Los eventos distinguen agregar, mover y eliminar (5)

## Serialización (15)

- [ ] `Tarjeta`/`Columna`/`Tablero` serializan y reconstruyen (10)
- [ ] El JSON inválido lanza `FormatException` (5)

## Calidad y verificación (15)

- [ ] `dart analyze` sin issues (5)
- [ ] Tests de referencia en verde (10)

## Total: 100
