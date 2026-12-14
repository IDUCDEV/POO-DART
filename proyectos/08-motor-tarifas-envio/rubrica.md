# Rúbrica — Proyecto 08: Motor de tarifas de envío

## Result y errores como valores (20)

- [ ] `Result` es `sealed` con `Ok` y `Err` (5)
- [ ] `map` transforma `Ok` y conserva el `Fallo` de `Err` (5)
- [ ] `flatMap` encadena y corta en el primer error (5)
- [ ] `getOrElse` y `fold` consumen ambos caminos (5)

## Invariantes con smart constructors (20)

- [ ] `Peso.crear` valida positivo y máximo con códigos estables (8)
- [ ] `Direccion.crear` valida calle y CP sin lanzar (8)
- [ ] Los value objects solo se construyen con datos válidos (4)

## Especificaciones combinables (15)

- [ ] `Especificacion` ofrece `y`, `o` y `no` (6)
- [ ] `PesoMaximo`, `ZonaPermitida`, `EsExpress` y `EsAsegurado` implementadas (5)
- [ ] `Predicado` permite reglas ad hoc (4)

## Tarifa y decoradores (25)

- [ ] La base por zona y el precio por kilo son correctos (8)
- [ ] Los kilos se redondean hacia arriba (4)
- [ ] Express suma el recargo (4)
- [ ] Los decoradores se aplican en orden y el seguro respeta la marca (6)
- [ ] La cobertura devuelve `Err('fuera_cobertura')` (3)

## Caso de uso (10)

- [ ] `ServicioEnvios.cotizar` propaga el primer fallo (6)
- [ ] Devuelve `Result<Cotizacion>` con todos los datos (4)

## Calidad y verificación (10)

- [ ] `dart analyze` sin issues en `lib/`, `starter/` y `solucion/` (3)
- [ ] Tests de referencia en verde (3)
- [ ] El verificador del starter pasa con la entrega resuelta (4)

## Total: 100
