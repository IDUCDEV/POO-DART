# 21 - Extension types y seguridad de tipos

## Objetivo
Dar significado de dominio a tipos primitivos con extension types, evitando mezclar valores que comparten representación pero no semántica.

## Conceptos clave
- **Extension type**: envoltorio de tiempo de compilación sobre un tipo existente; a diferencia de una clase, se borra en runtime (coste cero).
- **`extension type UserId(String value)`**: da un nombre de dominio a un `String` sin crear un objeto real.
- **Errores de mezcla**: `UserId` y `Email` no son intercambiables aunque ambos envuelvan `String`.
- **Factory validante**: `Email.parse`/`UserId.parse` validan y lanzan una excepción de dominio.
- **Representación subyacente**: se accede con `.value`; el tipo subyacente sigue siendo accesible explícitamente.
- **Método de extensión**: se pueden añadir getters y métodos al extension type.
- **Cuándo usarlo**: identificadores, unidades, moneda, tokens; valores con reglas de validación simples.

## Diagrama

```mermaid
flowchart LR
  A[String crudo] -->|UserId.parse| B[UserId]
  A -->|Email.parse en fallo| C[ArgumentException]
  A -->|Email.parse en éxito| D[Email]
  B --> E[servicio.buscarPorUsuario]
  D --> F[servicio.enviarA]
  B -. no asignable .-> D
```

## Ejemplo
`ejemplo.dart` crea `UserId` y `Email` validados, demuestra que el compilador impide intercambiarlos y usa métodos del extension type.

```bash
dart run modules/21-extension-types-seguridad-tipos/ejemplo.dart
```
