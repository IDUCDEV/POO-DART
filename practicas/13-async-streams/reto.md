# Reto 13 - Async y Streams

## Objetivo
Implementar funciones asíncronas y un stream con manejo de errores.

## Consigna
1. Implementa `Future<int> obtenerNumeroSeguro(String entrada)` que valide y parseé la entrada.
2. Implementa `Future<int> duplicarAsync(String entrada)` que use `await`.
3. Implementa `Stream<int> cuentaRegresiva(int desde)` que emita valores hasta 0.
4. Maneja errores con una excepción personalizada o `FormatException` según el caso.

## Criterios de aceptación
- `duplicarAsync` usa `async/await`.
- `cuentaRegresiva` emite una secuencia ordenada.
- La solución se ejecuta con `dart run`.
