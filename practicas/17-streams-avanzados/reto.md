# Reto 17 - Streams avanzados

## Objetivo
Implementar búsquedas basadas en streams, combinar futuros y recuperar errores de un stream.

## Consigna
1. Implementa `Buscador` en `lib/practicas/solucion_17_streams_avanzados.dart`:
   - `buscar(String consulta)` devuelve un `Stream<String>` con las coincidencias del catálogo (case-insensitive) y emite `ArgumentError` si la consulta está vacía;
   - `resultadosPorLote(String consulta, {int tamano = 2})` agrupa las coincidencias en lotes.
2. Implementa `cargarTodo<T>(Iterable<Future<T>>)` usando `Future.wait`.
3. Implementa `duplicar`, `expandirPares` y `recuperarConMenosUno` para componer streams.
4. Implementa `primerEvento(Stream<String>)` con un `Completer` que resuelva con el primer evento.
5. Crea `practicas/17-streams-avanzados/solucion.dart` que importe la API y demuestre el flujo.

## Criterios de aceptación
- `buscar('dart')` emite las coincidencias en orden y `buscar('  ')` emite un error.
- `resultadosPorLote` respeta el tamaño de lote.
- `cargarTodo` conserva el orden de los resultados.
- `recuperarConMenosUno` transforma el error en `-1` y cierra el stream.
- `primerEvento` resuelve con el primer valor y falla si el stream termina vacío.
- La solución se ejecuta con `dart run`.
