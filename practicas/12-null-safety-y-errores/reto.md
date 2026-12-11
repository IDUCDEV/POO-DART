# Reto 12 - Null Safety y Errores

## Objetivo
Implementar parsing/validación segura con null safety y excepciones personalizadas.

## Consigna
1. Crea una excepción de dominio (ej. `EntradaInvalidaException`).
2. Implementa `parsearEdad(String? valor)` que:
   - rechace `null`/vacío/no numérico/negativo,
   - retorne `int` válido.
3. Implementa `normalizarAlias(String? alias)` que use `?.`, `??` y `trim()`.
4. Crea una función que construya un objeto de usuario validado (usa `required` y `late` en algún punto razonable).

## Criterios de aceptación
- No se usan `!` innecesarios; se maneja nulidad explícitamente.
- Errores de dominio se expresan con excepción personalizada.
- La solución se ejecuta con `dart run`.
