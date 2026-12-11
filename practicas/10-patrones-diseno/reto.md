# Reto 10 - Patrones de diseño

## Objetivo
Implementar Factory, Strategy y Observer en un flujo simple de pedidos.

## Consigna
1. Crea una jerarquía `CanalNotificacion` y una `CanalFactory` (`email`, `sms`).
2. Crea una estrategia de precio (`PrecioNormal`, `PrecioConDescuento`).
3. Implementa un `PedidoObservable` que notifique a observadores cuando cambie el estado.
4. Crea un servicio que use factory + strategy + observer para procesar un pedido.

## Criterios de aceptación
- La factory lanza error ante tipos desconocidos.
- La strategy cambia el total sin modificar el servicio.
- Los observadores reciben eventos.
- La solución se ejecuta con `dart run`.
