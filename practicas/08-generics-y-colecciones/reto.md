# Reto 08 - Generics y Colecciones

## Objetivo
Implementar un repositorio genérico y operaciones con colecciones/iterables.

## Consigna
1. Define una clase base `Articulo` con `id`, `nombre`, `precio` y `cantidad`.
2. Crea `Producto` como implementación concreta.
3. Implementa `Inventario<T extends Articulo>` con:
   - `agregar`
   - `obtenerPorId`
   - `listar`
   - `filtrarPorNombre`
   - `valorTotal`
4. Agrega una función utilitaria que retorne los nombres en mayúsculas usando `map`.

## Criterios de aceptación
- El inventario funciona de forma type-safe con generics.
- `valorTotal` usa operaciones de colección (`fold`).
- La solución se ejecuta con `dart run`.
