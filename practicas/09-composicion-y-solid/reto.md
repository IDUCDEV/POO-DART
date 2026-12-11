# Reto 09 - Composición y SOLID

## Objetivo
Aplicar composición y principios SOLID para construir un checkout extensible.

## Consigna
1. Define un contrato `PoliticaDescuento` y al menos dos implementaciones (`SinDescuento`, `DescuentoFijo`).
2. Crea `MotorPrecios` que dependa de la abstracción (DIP) y calcule el total.
3. Define `CanalNotificacion` y una implementación que acumule mensajes (para testear).
4. Crea `CheckoutService` que componga `MotorPrecios` + `CanalNotificacion`.
5. El total no debe ser negativo.

## Criterios de aceptación
- Se puede cambiar la política de descuento sin modificar `CheckoutService`.
- El servicio notifica el total calculado.
- La solución se ejecuta con `dart run`.
