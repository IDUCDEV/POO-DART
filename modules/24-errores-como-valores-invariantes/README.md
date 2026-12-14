# 24 - Errores como valores e invariantes

## Objetivo

Modelar fallos esperados como datos (`Result`) y validar en la frontera con smart
constructors, para que los estados ilegales no puedan existir dentro del dominio.

## Conceptos clave

- **Result sellado**: `Ok<T>` o `Fallo<T>`; el `switch` obliga a tratar ambos casos.
- **Smart constructor**: un constructor privado más una función `parse`/`crear` que valida.
- **Parse, don't validate**: convierte datos sin garantías en tipos que ya cumplen la regla.
- **Invariante**: condición que siempre se cumple en un objeto válido (edad 0-120, email con forma).
- **Fallos esperados vs bugs**: un email mal escrito es un `Fallo`; un bug de programación sigue siendo una excepción.

## Diagrama

```mermaid
flowchart LR
  A[String sin validar] --> B{Email.parse}
  B -- inválido --> C[Fallo&lt;Email&gt;]
  B -- válido --> D[Ok&lt;Email&gt;]
  D --> E[RegistrarUsuario]
  E --> F[Usuario con Email y Edad válidos]
  C --> G[switch exhaustivo]
  F --> G
```

La única forma de obtener un `Email` es pasar por `parse`. El resto del dominio recibe
un `Email`, no un `String`, así que no necesita volver a comprobarlo.

## Cuándo no usarlo

No conviertas en `Result` todo lo que puede fallar. Para errores de programación
(`StateError`, `ArgumentError` por un bug) o fallos irrecuperables, una excepción es más
directa. Usa `Result` en fronteras donde el fallo es parte del flujo esperado: entrada de
usuario, parseo de JSON, llamadas externas o reglas de negocio que el llamador debe tratar.
Evita también envolver un único campo trivial si el tipo ya lo garantiza.

## Errores comunes

- **Validar y devolver el dato original**: si `parse` devuelve el `String`, la garantía se pierde.
- **Constructor público que salta la validación**: permite crear un `Email` inválido.
- **Mezclar `throw` y `Result` sin criterio**: el llamador no sabe qué debe capturar.
- **Ignorar el `Fallo`**: un `switch` incompleto o un `_` que descarta el mensaje oculta el problema.
- **Validar dos veces**: si el tipo ya está validado, repetir la comprobación en cada método es ruido.

## Autoevaluación

1. ¿Por qué `Email.parse` devuelve `Resultado<Email>` y no `bool`?
2. ¿Qué diferencia hay entre un fallo esperado y un bug?
3. ¿Cómo impides que exista un `Usuario` con edad 300?
4. ¿Qué gana el `switch` con un `Result` sellado frente a un `try/catch`?

## Ejemplo

`ejemplo.dart` parsea email y edad, construye un `Usuario` solo si ambos son válidos y
trata el resultado con un `switch` exhaustivo. Los constructores privados impiden crear
valores inválidos por accidente.

```bash
dart run modules/24-errores-como-valores-invariantes/ejemplo.dart
```
