# Proyecto 03 — Kanban reactivo

## Contexto

Un equipo quiere un tablero Kanban donde cada acción (agregar, mover y eliminar tarjetas) sea reversible y observable. El tablero debe emitir eventos a quien se suscriba (por ejemplo, para actualizar una UI) y poder guardarse/recuperarse en JSON.

Este proyecto integra: modelado con colecciones, el patrón **Command** (con undo/redo), el patrón **Observer** mediante `Stream`, y serialización JSON.

## Requisitos funcionales

1. Crear un tablero con columnas (`todo`, `doing`, `done`, …) y tarjetas (id, título).
2. Agregar, mover y eliminar tarjetas.
3. Encapsular cada acción en un `Comando` con `ejecutar` y `deshacer`.
4. Mantener un historial con `deshacer` y `rehacer`.
5. Publicar `EventoTablero` (`TarjetaAgregada`, `TarjetaMovida`, `TarjetaEliminada`) por un `Stream`.
6. Serializar el tablero completo y reconstruirlo.

## Reglas de negocio

- No se permiten columnas duplicadas.
- Mover o eliminar una tarjeta inexistente es un error de dominio.
- `deshacer` restaura el estado anterior (incluida la posición de la tarjeta).
- `rehacer` reaplica el último comando deshecho.
- Ejecutar un comando nuevo limpia la pila de rehacer.

## Requisitos no funcionales

- Solo SDK de Dart (`dart:async`, `dart:convert`). Sin dependencias nuevas.
- Eventos observables con `StreamController.broadcast`.
- Tests deterministas con `pumpEventQueue`; limpio con `dart analyze`.

## Modelo (diagrama de clases)

```mermaid
classDiagram
  class Tablero {
    +agregarColumna(Columna)
    +agregarTarjeta(columnaId, Tarjeta)
    +moverTarjeta(tarjetaId, destinoId)
    +eliminarTarjeta(tarjetaId) Tarjeta
    +columnaDe(tarjetaId) String?
    +eventos Stream~EventoTablero~
    +toJsonTexto() String
  }
  class Columna {
    +String id
    +String titulo
    +List~Tarjeta~ tarjetas
    +agregar(Tarjeta, indice)
    +quitar(tarjetaId) Tarjeta?
  }
  class Tarjeta {
    +String id
    +String titulo
    +toJson()
    +fromJson()
  }
  class Comando {
    <<interface>>
    +ejecutar(Tablero)
    +deshacer(Tablero)
  }
  class AgregarTarjeta
  class MoverTarjeta
  class EliminarTarjeta
  class HistorialComandos {
    +ejecutar(Comando, Tablero)
    +deshacer(Tablero)
    +rehacer(Tablero)
  }
  class EventoTablero {
    <<sealed>>
  }
  class TarjetaAgregada
  class TarjetaMovida
  class TarjetaEliminada
  Tablero o-- Columna
  Columna o-- Tarjeta
  HistorialComandos --> Comando
  Comando <|.. AgregarTarjeta
  Comando <|.. MoverTarjeta
  Comando <|.. EliminarTarjeta
  Tablero --> EventoTablero
  EventoTablero <|-- TarjetaAgregada
  EventoTablero <|-- TarjetaMovida
  EventoTablero <|-- TarjetaEliminada
```

## Flujo ejecutar / deshacer

```mermaid
sequenceDiagram
  participant H as HistorialComandos
  participant C as Comando
  participant T as Tablero
  H->>C: ejecutar(T)
  C->>T: agregar/mover/eliminar
  T-->>T: emite EventoTablero
  H->>H: apila en realizados
  Note over H: deshacer()
  H->>C: deshacer(T)
  C->>T: operación inversa
  T-->>T: emite EventoTablero
  H->>H: apila en deshechos
```

## Criterios de aceptación

- **Cuando** se agrega una tarjeta y se deshace, **entonces** la tarjeta ya no está.
- **Cuando** se mueve una tarjeta y se deshace, **entonces** vuelve a su columna de origen.
- **Cuando** se elimina una tarjeta y se deshace, **entonces** reaparece en su posición original.
- **Cuando** se ejecuta un comando nuevo tras deshacer, **entonces** no se puede rehacer el anterior.
- **Cuando** ocurre una acción, **entonces** se emite el evento correspondiente.
- **Dado** un tablero serializado, **cuando** se reconstruye, **entonces** conserva columnas y tarjetas en orden.

## Punto de partida

- Completa `starter/kanban.dart`.
- Compara con `solucion/kanban.dart` y `lib/proyectos/kanban.dart`.
- Tests de referencia: `test/proyectos/proyecto_03_kanban_test.dart`.
