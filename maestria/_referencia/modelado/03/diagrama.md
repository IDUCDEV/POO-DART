# Diagrama de referencia — ejercicio 03

```mermaid
stateDiagram-v2
  [*] --> activa
  activa --> vencida: marcarVencida
  activa --> cancelada: cancelar
  vencida --> cancelada: cancelar
  cancelada --> cancelada: renovar rechazada
  activa --> [*]
  vencida --> [*]
  cancelada --> [*]
```
