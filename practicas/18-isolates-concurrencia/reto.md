# Reto 18 - Isolates y concurrencia

## Objetivo
Mover trabajo CPU-bound a isolates y comunicar resultados por mensajes.

## Consigna
1. Implementa en `lib/practicas/solucion_18_isolates_concurrencia.dart`:
   - `Future<int> contarPrimos(int limite)` usando `Isolate.run`;
   - `Future<int> procesarEnIsolate(List<int> valores)` que cree un isolate con `Isolate.spawn`, reciba un `SendPort` y devuelva la suma de la lista.
2. Mantén las funciones de cálculo como funciones top-level para poder enviarlas a otro isolate.
3. Crea `practicas/18-isolates-concurrencia/solucion.dart` que importe la API y demuestre ambos casos.

## Criterios de aceptación
- `contarPrimos(30)` devuelve `10` y `contarPrimos(1)` devuelve `0`.
- `procesarEnIsolate([1, 2, 3, 4])` devuelve `10`.
- La comunicación usa `SendPort`/`ReceivePort` y no memoria compartida.
- El event loop principal no ejecuta el bucle de cálculo directamente.
- La solución se ejecuta con `dart run`.
