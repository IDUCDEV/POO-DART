# Reto 15 - Operadores y clases callable

## Objetivo
Implementar una fracción normalizada que use operadores y sea invocable.

## Consigna
1. Implementa `Fraccion` en `lib/practicas/solucion_15_operadores_callable.dart` con:
   - constructor `Fraccion(int numerador, int denominador)` que normalice con mcd y denominador positivo;
   - `ArgumentError` si el denominador es cero;
   - operadores `+`, `-`, `*`, `<`, `>`, `<=`, `>=`;
   - operador `[]` para acceder a `[0]` numerador y `[1]` denominador;
   - `call()` que devuelva el valor decimal;
   - `Comparable<Fraccion>`, `==` y `hashCode` coherentes.
2. Crea `practicas/15-operadores-y-clases-callable/solucion.dart` que importe la API y demuestre las operaciones.

## Criterios de aceptación
- `Fraccion(2, 4)` es igual a `Fraccion(1, 2)` y se imprime como `1/2`.
- Un denominador negativo se normaliza (`Fraccion(1, -2)` → `-1/2`).
- La suma, resta, producto y comparación devuelven resultados correctos.
- `Fraccion(1, 4)()` devuelve `0.25`.
- Acceder a un índice distinto de 0/1 lanza `RangeError`.
- La solución se ejecuta con `dart run`.
