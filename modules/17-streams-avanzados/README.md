# 17 - Streams avanzados

## Objetivo
Componer streams y futuros más allá de `await for`: controladores, transformadores, propagación de errores, `Completer` y combinación de futuros.

## Conceptos clave
- **`StreamController`**: crea streams manualmente; `broadcast` permite varios suscriptores.
- **`StreamSubscription`**: controla `pause`, `resume` y `cancel`.
- **`transform`/`expand`/`where`/`map`**: pipelines de eventos.
- **Errores en streams**: `handleError`/`StreamTransformer.fromHandlers` permiten recuperar o transformar errores.
- **`Completer`**: conecta un evento o callback con un `Future`.
- **Combinar futuros**: `Future.wait`, `Future.any` y `timeout`.
- **Lotes**: agrupar eventos con estado local dentro de un `async*`.

## Diagrama

```mermaid
flowchart LR
  A[StreamController.broadcast] --> B[Stream]
  B --> C[map / where / expand]
  C --> D[transform]
  D --> E[Suscriptores]
  F[Futuros] --> G[Future.wait / any / timeout]
  H[Evento o callback] --> I[Completer]
  I --> J[Future]
```

## Ejemplo
`ejemplo.dart` emite eventos a dos suscriptores con un `StreamController` broadcast, combina futuros con `Future.wait`, transforma un stream con errores y completa un `Completer`.

```bash
dart run modules/17-streams-avanzados/ejemplo.dart
```
