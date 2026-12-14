# Proyecto 07 — Servicio de suscripciones

## Contexto

Una empresa de software vende planes de suscripción mensual. El equipo quiere un caso de uso que pueda ejecutarse contra una pasarela real en producción y contra adaptadores en memoria en los tests, **sin cambiar una línea del servicio**. No hay interfaz gráfica: el entregable es una librería Dart con un composition root ejecutable.

Este proyecto integra: **puertos y adaptadores**, **inyección por constructor**, **composition root**, reloj inyectable y transiciones de estado del dominio.

## Requisitos funcionales

1. Definir los puertos `Reloj`, `PasarelaPago`, `RepositorioSuscripciones` y `Notificador`.
2. Implementar adaptadores en memoria para los cuatro puertos (y uno de consola para notificar).
3. Modelar `Plan` (precio mensual y duración) y `Suscripcion` (periodo y estado).
4. Implementar `ServicioSuscripciones.alta`: cobrar, crear, guardar y notificar.
5. Implementar `renovar`: cobrar y extender el periodo.
6. Implementar `cancelar`: cambiar el estado y notificar.
7. Implementar `vencidas`: detectar con el reloj inyectado y marcar el estado.
8. Cablear todo en un `ContenedorSuscripciones` con una factoría de producción y otra de pruebas.

## Reglas de negocio

- El alta exige un `clienteId` no vacío y un plan con precio positivo.
- El cobro ocurre **antes** de guardar: si la pasarela rechaza, no se crea la suscripción ni se notifica.
- La duración del periodo es la del plan (30 días por defecto).
- Renovar una suscripción vigente extiende desde su `fin` actual; si ya venció, extiende desde `ahora`.
- Una suscripción cancelada no se puede renovar ni volver a cancelar.
- `vencidas` solo considera suscripciones activas y las marca como `vencidas`.
- Las notificaciones se envían al `clienteId` y mencionan el id de la suscripción.
- El servicio no puede llamar a `DateTime.now()` directamente: siempre usa el `Reloj` inyectado.

## Requisitos no funcionales

- Solo SDK de Dart. Sin dependencias nuevas.
- El servicio depende solo de interfaces, nunca de adaptadores concretos.
- Dos contenedores distintos no comparten estado.
- Limpio con `dart analyze`, verde con `dart test` y verificable con el script del starter.

## Puertos y adaptadores

```mermaid
classDiagram
  class ServicioSuscripciones {
    +alta(clienteId, plan) Suscripcion
    +renovar(id) Suscripcion
    +cancelar(id)
    +vencidas() List~Suscripcion~
  }
  class Reloj {
    <<interface>>
    +ahora() DateTime
  }
  class PasarelaPago {
    <<interface>>
    +cobrar(clienteId, importe, concepto) Cobro
  }
  class RepositorioSuscripciones {
    <<interface>>
    +guardar(Suscripcion)
    +buscar(id) Suscripcion
    +listar() List~Suscripcion~
    +porCliente(clienteId) List~Suscripcion~
  }
  class Notificador {
    <<interface>>
    +enviar(destino, mensaje)
  }
  ServicioSuscripciones --> Reloj
  ServicioSuscripciones --> PasarelaPago
  ServicioSuscripciones --> RepositorioSuscripciones
  ServicioSuscripciones --> Notificador
  Reloj <|.. RelojSistema
  Reloj <|.. RelojFijo
  PasarelaPago <|.. PasarelaEnMemoria
  RepositorioSuscripciones <|.. RepositorioSuscripcionesEnMemoria
  Notificador <|.. NotificadorEnMemoria
  Notificador <|.. NotificadorConsola
```

Las flechas del servicio apuntan **solo a las interfaces**. El composition root es el único lugar que conoce `RelojSistema`, `PasarelaEnMemoria` o `NotificadorConsola`.

## Flujo de alta

```mermaid
sequenceDiagram
  actor C as Cliente
  participant S as ServicioSuscripciones
  participant P as PasarelaPago
  participant R as RepositorioSuscripciones
  participant N as Notificador
  C->>S: alta(clienteId, plan)
  S->>P: cobrar(clienteId, precio, concepto)
  alt pago aprobado
    P-->>S: Cobro aprobado
    S->>S: crear Suscripcion con reloj.ahora()
    S->>R: guardar(suscripcion)
    S->>N: enviar(clienteId, mensaje)
    S-->>C: Suscripcion
  else pago rechazado
    P-->>S: Cobro rechazado
    S-->>C: PagoRechazadoException
  end
```

## Ciclo de vida

```mermaid
stateDiagram-v2
  [*] --> activa: alta
  activa --> activa: renovar
  vencida --> activa: renovar
  activa --> vencida: vencidas()
  activa --> cancelada: cancelar
  cancelada --> [*]
```

## Composition root

```mermaid
flowchart LR
  subgraph Pruebas
    RF[RelojFijo] --> SC[ServicioSuscripciones]
    PM[PasarelaEnMemoria] --> SC
    RM[RepositorioEnMemoria] --> SC
    NM[NotificadorEnMemoria] --> SC
  end
  subgraph Producción
    RS[RelojSistema] --> SP[ServicioSuscripciones]
    PP[PasarelaEnMemoria] --> SP
    RP[RepositorioEnMemoria] --> SP
    NC[NotificadorConsola] --> SP
  end
```

`ContenedorSuscripciones.pruebas` y `ContenedorSuscripciones.produccion` construyen el mismo servicio con dependencias distintas.

## Criterios de aceptación

- **Dado** un reloj fijo, **cuando** se da de alta un plan de 30 días, **entonces** el periodo va de `ahora` a `ahora + 30 días`.
- **Dado** un pago rechazado, **cuando** se intenta el alta, **entonces** se lanza `PagoRechazadoException` y el repositorio queda vacío.
- **Dado** un alta correcta, **entonces** la pasarela registra un cobro y el notificador un mensaje.
- **Cuando** se renueva una suscripción vigente, **entonces** el nuevo `fin` es el anterior más la duración del plan.
- **Cuando** se renueva una vencida, **entonces** el nuevo periodo empieza en el momento actual.
- **Cuando** se cancela, **entonces** el estado es `cancelada` y no se puede renovar ni cancelar de nuevo.
- **Cuando** el reloj avanza más allá del fin, **entonces** `vencidas` devuelve y marca esa suscripción.
- **Cuando** se construyen dos contenedores de pruebas, **entonces** sus repositorios no comparten estado.

## Punto de partida

- Completa `starter/suscripciones.dart`.
- Verifica tu entrega con `dart run proyectos/07-servicio-suscripciones/starter/verificar_starter.dart`.
- Compara con `solucion/suscripciones.dart` y `lib/proyectos/suscripciones.dart`.
- Tests de referencia: `test/proyectos/proyecto_07_suscripciones_test.dart`.
