# Requisitos — ejercicio 03

El ciclo de vida de una suscripción empieza en `activa`. Puede marcarse como `vencida` o cancelarse; una vez cancelada no puede volver a `activa`. El estado final se alcanza desde cualquiera de los tres estados.

- **R01** — Los tres estados del ciclo son `activa`, `vencida` y `cancelada`, con un estado inicial y uno final.
- **R02** — Desde `activa` hay transiciones explícitas a `vencida` y a `cancelada`.

Dibuja un `stateDiagram-v2` en `diagrama.md`. No edites ningún archivo de `lib/`.
