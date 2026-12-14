# Rúbrica — Proyecto 10: Capstone de arquitectura

## Dominio (15)

- [ ] `SolicitudGasto` valida id, empleado, concepto e importe (6)
- [ ] `EstadoSolicitud` es `sealed` y el `switch` es exhaustivo (5)
- [ ] `UmbralAprobacion` decide con el reloj recibido (4)

## Aplicación (25)

- [ ] `crear` evalúa la política, guarda y notifica (7)
- [ ] `aprobar` y `rechazar` exigen estado pendiente y validan sus datos (8)
- [ ] `pendientes`, `deEmpleado` y `totalAprobado` son correctos (6)
- [ ] Los ids continúan desde los datos persistidos (4)

## Infraestructura (20)

- [ ] El mapeador JSON hace round-trip de los tres estados (8)
- [ ] `RepositorioGastosJson` carga, guarda y falla con JSON corrupto (8)
- [ ] `AlmacenEnMemoria` y `AlmacenArchivo` implementan el puerto (4)

## Fronteras y composition root (25)

- [ ] El dominio no importa `dart:io`, `dart:convert` ni capas externas (8)
- [ ] La aplicación no importa infraestructura (5)
- [ ] `ComposicionGastos` cablea en memoria, persistente y producción (7)
- [ ] El fitness test pasa y protege la regla de dependencias (5)

## Calidad y verificación (15)

- [ ] `dart analyze` sin issues en `starter/`, `solucion/` y `lib/` (4)
- [ ] Tests de referencia en verde (4)
- [ ] El verificador del starter pasa con la entrega resuelta (4)
- [ ] La demo de `solucion/` ejecuta y muestra el flujo completo (3)

## Total: 100
