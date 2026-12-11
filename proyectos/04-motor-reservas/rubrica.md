# Rúbrica — Proyecto 04: Motor de reservas

## Rangos y value objects (20)

- [ ] `RangoFechas` valida `fin > inicio` (5)
- [ ] Calcula noches correctamente (5)
- [ ] Implementa `contiene` con intervalo semiabierto (5)
- [ ] `solapaCon` excluye rangos adyacentes (5)

## Precios con Strategy (20)

- [ ] `PoliticaPrecio` es una interfaz (5)
- [ ] `PrecioBase` multiplica por noches (5)
- [ ] `PrecioTemporadaAlta` recarga solo las noches en temporada (10)

## Reservas y disponibilidad (20)

- [ ] `reservar` valida recurso y disponibilidad (10)
- [ ] Los solapamientos se rechazan con excepción de dominio (10)

## Idempotencia (10)

- [ ] Reintentar con la misma clave devuelve la reserva original (10)

## Cancelación y reembolso (20)

- [ ] `PoliticaReembolso` es una interfaz y hay una implementación escalonada (10)
- [ ] Cancelar libera el rango y evita dobles cancelaciones (10)

## Serialización (5)

- [ ] La reserva hace round-trip conservando el estado de cancelación (5)

## Calidad y verificación (5)

- [ ] `dart analyze` sin issues (2)
- [ ] Tests de referencia en verde (3)

## Total: 100
