# 13 - Async y Streams

## Objetivo
Trabajar con operaciones asíncronas en Dart usando `Future`, `async/await`, manejo de errores y `Stream`.

## Conceptos clave
- **Future**: resultado asíncrono único.
- **async/await**: composición legible de asincronía.
- **try/catch async**: manejo de errores en flujos asíncronos.
- **Stream**: secuencia asíncrona de múltiples valores.

## Diagrama

```mermaid
flowchart LR
  A[llamar API simulada] --> B[Future]
  B --> C[await]
  C --> D{ok/error}
  D -- ok --> E[procesar resultado]
  D -- error --> F[manejar excepción]
  G[Stream contador] --> H[await for / listen]
  H --> I[emitir valores en el tiempo]
```

## Ejemplo
`ejemplo.dart` simula una consulta async y consume un stream de eventos.

```bash
dart run modules/13-async-streams/ejemplo.dart
```
