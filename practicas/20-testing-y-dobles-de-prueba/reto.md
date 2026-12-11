# Reto 20 - Testing y dobles de prueba

## Objetivo
Implementar un servicio testeable y su propio doble de prueba manual.

## Consigna
1. Implementa en `lib/practicas/solucion_20_testing.dart`:
   - `Producto` (`id`, `nombre`, `precioCentavos`) y la interfaz `RepositorioProductos` con `buscarPorId`;
   - `ServicioCarrito` con `agregar`, `lineas`, `unidades`, `totalCentavos` y `vaciar`;
   - excepciones `ProductoNoEncontradoException` y `CarritoVacioException`;
   - validación de `cantidad > 0`.
2. Crea `practicas/20-testing-y-dobles-de-prueba/solucion.dart` con un `RepositorioProductos` fake en memoria que demuestre el servicio.
3. El test del reto (`test/practicas/reto_20_testing_test.dart`) usará un fake con contador de consultas, `group`, `setUp`, `tearDown` y matchers.

## Criterios de aceptación
- Agregar productos válidos acumula unidades y calcula el total.
- Una cantidad no positiva lanza `ArgumentError`.
- Un producto inexistente lanza `ProductoNoEncontradoException`.
- `totalCentavos` con carrito vacío lanza `CarritoVacioException`.
- `lineas` no puede mutarse desde fuera.
- La solución se ejecuta con `dart run`.
