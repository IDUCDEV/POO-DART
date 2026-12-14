# Rúbrica — Proyecto 07: Servicio de suscripciones

## Puertos y dominio (20)

- [ ] Los cuatro puertos son `abstract interface class` (8)
- [ ] `Plan` valida precio y duración (4)
- [ ] `Suscripcion` modela periodo y estado con transiciones válidas (8)

## Adaptadores (15)

- [ ] `RelojFijo` permite avanzar el tiempo de forma determinista (5)
- [ ] `PasarelaEnMemoria` registra cobros y puede simular rechazos (5)
- [ ] Repositorio y notificador en memoria no comparten estado entre instancias (5)

## Caso de uso (30)

- [ ] `alta` cobra, crea con el reloj inyectado, guarda y notifica (10)
- [ ] Un pago rechazado no guarda ni notifica (5)
- [ ] `renovar` extiende desde el fin vigente o desde `ahora` si venció (7)
- [ ] `cancelar` aplica la transición y notifica (5)
- [ ] `vencidas` usa el reloj y marca solo las activas fuera de periodo (3)

## Composition root (15)

- [ ] `ContenedorSuscripciones.pruebas` cablea reloj, pasarela, repositorio y notificador (8)
- [ ] `ContenedorSuscripciones.produccion` usa `RelojSistema` y `NotificadorConsola` (7)

## Diseño y determinismo (10)

- [ ] El servicio no instancia adaptadores ni usa `DateTime.now()` (6)
- [ ] El servicio depende solo de interfaces (4)

## Calidad y verificación (10)

- [ ] `dart analyze` sin issues en `lib/`, `starter/` y `solucion/` (3)
- [ ] Tests de referencia en verde (3)
- [ ] El verificador del starter pasa con la entrega resuelta (4)

## Total: 100
