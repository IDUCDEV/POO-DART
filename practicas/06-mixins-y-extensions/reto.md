# Reto 06 - Mixins y Extensions

## Objetivo
Practicar mixins con restricción `on` y extensions para extender tipos existentes.

## Consigna
1. Crea una base `EntidadBase` con un `id`.
2. Crea un mixin `Rastreable` que solo se pueda usar en `EntidadBase` y que acumule eventos en `historial`.
3. Crea la clase `Documento` que use `Rastreable` y permita cambiar su `contenido` registrando el cambio.
4. Crea una extension sobre `String` llamada `NormalizacionTexto` con:
   - `sinEspaciosExtra`: elimina espacios al inicio/fin y colapsa espacios internos.
   - `aEtiqueta()`: devuelve el texto normalizado en minúsculas y con guiones.

## Criterios de aceptación
- `Documento` mezcla `Rastreable` y conserva historial de cambios.
- La extension funciona sobre cualquier `String`.
- La solución se ejecuta con `dart run`.
