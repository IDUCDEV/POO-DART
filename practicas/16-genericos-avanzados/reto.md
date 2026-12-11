# Reto 16 - Genéricos avanzados

## Objetivo
Construir un repositorio genérico con constraints, un resultado tipado y una función genérica de agrupación.

## Consigna
1. Define una interfaz `Entidad` con `String get id` y una clase `Producto` que la implemente.
2. Implementa `Repositorio<T extends Entidad>` en `lib/practicas/solucion_16_genericos_avanzados.dart` con:
   - `agregar(T)` que lance `ArgumentError` si el `id` ya existe;
   - `buscar(String)`, `eliminar(String)`, `cantidad`, `todos`;
   - `filtrar(bool Function(T))` y `mapear<R>(R Function(T))`.
3. Implementa `Resultado<T>` como clase `sealed` con `Exito<T>` y `Fallo<T>`, y una función `foldResultado<T, R>` exhaustiva.
4. Implementa `agruparPor<T, K>(Iterable<T>, K Function(T))`.
5. Crea `practicas/16-genericos-avanzados/solucion.dart` que importe la API y demuestre su uso.

## Criterios de aceptación
- El repositorio respeta el constraint `T extends Entidad` y devuelve `List<T>`/`List<R>` tipadas.
- Agregar un `id` duplicado lanza `ArgumentError`.
- `foldResultado` transforma tanto `Exito` como `Fallo`.
- `agruparPor` agrupa elementos por la clave indicada.
- La solución se ejecuta con `dart run`.
