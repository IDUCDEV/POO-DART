# Rúbrica — Proyecto 09: Rescate de código legacy

## Comportamiento preservado (35)

- [ ] El contrato sigue en verde sin modificar los tests (15)
- [ ] Normal, VIP, multi-línea y truncado del IVA dan los mismos importes (10)
- [ ] Validaciones, numeración, búsqueda y copia de líneas se mantienen (10)

## Refactor del método gigante (20)

- [ ] `emitir` solo orquesta y delega en métodos con nombre (10)
- [ ] Validación, cálculo, numeración y persistencia están separados (10)

## Dependencias y constantes (15)

- [ ] El año se obtiene de un `Reloj` inyectado, no de `DateTime.now()` (8)
- [ ] Los porcentajes de IVA y descuento no son números mágicos (7)

## Claridad (15)

- [ ] No quedan comentarios `SMELL` en el código final (5)
- [ ] Nombres expresivos y sin ramas duplicadas (5)
- [ ] Los métodos tienen un tamaño legible (5)

## Calidad y verificación (15)

- [ ] `dart analyze` sin issues en `starter/` y `lib/` (5)
- [ ] `dart test` completo en verde (5)
- [ ] La demo de `solucion/` ejecuta y muestra el comportamiento (5)

## Total: 100
