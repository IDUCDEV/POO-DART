# Diagrama de referencia — ejercicio 01

```mermaid
classDiagram
  class Suscripcion {
    +String id
    +String clienteId
    +estaVigenteEn(DateTime) bool
    +renovar(DateTime, int?) void
    +cancelar() void
  }
  class Plan {
    +int duracionDias
    +double precio
  }
  class EstadoSuscripcion {
    <<enumeration>>
    activa
    vencida
    cancelada
  }
  Suscripcion --> Plan
  Suscripcion --> EstadoSuscripcion
```
