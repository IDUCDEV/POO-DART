# 18 - Isolates y concurrencia

## Objetivo
Ejecutar trabajo pesado en paralelo real usando isolates, entendiendo que no comparten memoria y se comunican por mensajes.

## Conceptos clave
- **Isolate**: unidad de concurrencia con su propia memoria y event loop; no hay hilos compartidos.
- **`Isolate.run`**: ejecuta una función una vez en un isolate nuevo y devuelve su resultado como `Future`.
- **`Isolate.spawn` + `SendPort`/`ReceivePort`**: crea un isolate de larga vida y se comunica por mensajes.
- **Mensajes sendables**: solo se pueden enviar valores primitivos, listas/mapas de sendables, `SendPort`, `TransferableTypedData`, etc.
- **Sin memoria compartida**: hay que copiar o transferir datos; no hay locks.
- **Cuándo usarlo**: tareas CPU-bound que bloquean el event loop principal.

## Diagrama

```mermaid
flowchart LR
  subgraph Main[Isolate principal]
    A[main / UI] --> B[Future]
  end
  subgraph Worker[Isolate de trabajo]
    C[contarPrimos]
  end
  B -- Isolate.run --> C
  C -- resultado --> B
  D[ReceivePort] -- SendPort --> E[Isolate.spawn]
  E -- mensaje --> D
```

## Ejemplo
`ejemplo.dart` cuenta primos con `Isolate.run` y suma una lista con un isolate creado por `Isolate.spawn` y un `SendPort`.

```bash
dart run modules/18-isolates-concurrencia/ejemplo.dart
```
