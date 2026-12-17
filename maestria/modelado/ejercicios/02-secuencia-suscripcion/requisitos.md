# Requisitos — ejercicio 02

El alta de una suscripción recibe un cliente y un plan. El servicio cobra el precio mediante la pasarela, guarda la suscripción resultante en el repositorio y envía un mensaje al notificador. Si el cobro se rechaza, no se guarda ni se notifica y se informa del rechazo al cliente.

- **R01** — En el camino correcto, el servicio pide cobro, guarda la suscripción y notifica al cliente.
- **R02** — En el camino rechazado, el servicio devuelve el error sin guardar ni notificar.

Dibuja un `sequenceDiagram` en `diagrama.md`. No edites ningún archivo de `lib/`.
