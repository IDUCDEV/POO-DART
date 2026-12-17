# Diagrama de referencia — ejercicio 02

```mermaid
sequenceDiagram
  actor C as Cliente
  participant S as ServicioSuscripciones
  participant P as PasarelaPago
  participant R as RepositorioSuscripciones
  participant N as Notificador
  C->>S: alta(clienteId, plan)
  S->>P: cobrar(clienteId, precio)
  alt pago aprobado
    P-->>S: Cobro aprobado
    S->>R: guardar(suscripcion)
    S->>N: enviar(clienteId, mensaje)
    S-->>C: Suscripcion
  else pago rechazado
    P-->>S: Pago rechazado
    S-->>C: PagoRechazadoException
  end
```
