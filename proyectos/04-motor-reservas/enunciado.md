# Proyecto 04 — Motor de reservas

## Contexto

Un negocio de alquiler de cabañas necesita un motor de reservas sin interfaz gráfica. Los recursos tienen un precio por noche; las reservas ocupan un rango de fechas y no pueden solaparse. El precio puede depender de la temporada y la cancelación devuelve un importe según la antelación. Además, el sistema debe tolerar reintentos de red sin duplicar reservas (idempotencia).

Este proyecto integra: rangos de fechas con solapamiento, el patrón **Strategy** (precio y reembolso), **idempotencia** con claves, excepciones de dominio y serialización JSON.

## Requisitos funcionales

1. Modelar `RangoFechas` (inicio/fin semiabierto) con noches, contención y solapamiento.
2. Registrar recursos con precio por noche.
3. Calcular el precio de una reserva con una `PoliticaPrecio` (`PrecioBase`, `PrecioTemporadaAlta`).
4. Reservar validando recurso y disponibilidad.
5. Soportar una `claveIdempotencia`: repetir la misma reserva devuelve la original.
6. Cancelar con una `PoliticaReembolso` (`ReembolsoEscalonado`) y liberar el rango.
7. Serializar y reconstruir reservas, conservando el estado de cancelación.

## Reglas de negocio

- Un rango exige `fin` posterior a `inicio`.
- Dos rangos se solapan si comparten al menos una noche; rangos adyacentes no lo hacen.
- No se reserva un recurso inexistente ni un rango no disponible.
- Una reserva cancelada deja de bloquear su rango.
- Cancelar dos veces la misma reserva es un error.
- La clave de idempotencia evita crear reservas duplicadas.

## Requisitos no funcionales

- Solo SDK de Dart. Sin dependencias nuevas.
- Fechas deterministas: `cancelar` recibe `ahora` explícito.
- Limpio con `dart analyze` y verde con `dart test`.

## Modelo (diagrama de clases)

```mermaid
classDiagram
  class RangoFechas {
    +DateTime inicio
    +DateTime fin
    +int noches
    +solapaCon(RangoFechas) bool
    +contiene(DateTime) bool
  }
  class Recurso {
    +String id
    +String nombre
    +Dinero precioNoche
  }
  class Reserva {
    +String id
    +String recursoId
    +RangoFechas rango
    +Dinero total
    +bool cancelada
    +toJson()
    +fromJson()
  }
  class PoliticaPrecio {
    <<interface>>
    +calcular(Recurso, RangoFechas) Dinero
  }
  class PrecioBase
  class PrecioTemporadaAlta
  class PoliticaReembolso {
    <<interface>>
    +calcular(Reserva, DateTime) Dinero
  }
  class ReembolsoEscalonado
  class MotorReservas {
    +registrarRecurso(Recurso)
    +estaDisponible(recursoId, RangoFechas) bool
    +reservar(recursoId, RangoFechas, claveIdempotencia) Reserva
    +cancelar(reservaId, ahora) Dinero
  }
  MotorReservas o-- Recurso
  MotorReservas o-- Reserva
  Reserva --> RangoFechas
  MotorReservas --> PoliticaPrecio
  MotorReservas --> PoliticaReembolso
  PoliticaPrecio <|.. PrecioBase
  PoliticaPrecio <|.. PrecioTemporadaAlta
  PoliticaReembolso <|.. ReembolsoEscalonado
```

## Solapamiento de rangos

```mermaid
flowchart LR
  A["Reserva [1, 4)"] --> B{"otro.inicio < 4 y 1 < otro.fin"}
  B -- sí --> C[Solapan]
  B -- no --> D[No solapan]
```

## Flujo de reserva y cancelación

```mermaid
sequenceDiagram
  actor C as Cliente
  participant M as MotorReservas
  participant P as PoliticaPrecio
  participant R as PoliticaReembolso
  C->>M: reservar(recursoId, rango, clave)
  M->>M: ¿clave ya usada?
  alt clave repetida
    M-->>C: Reserva existente
  else nueva
    M->>M: validar disponibilidad
    M->>P: calcular(recurso, rango)
    P-->>M: Dinero
    M-->>C: Reserva
  end
  C->>M: cancelar(reservaId, ahora)
  M->>R: calcular(reserva, ahora)
  R-->>M: Dinero (reembolso)
  M-->>C: reembolso y rango liberado
```

## Ciclo de vida de la reserva

```mermaid
stateDiagram-v2
  [*] --> Activa: reservar
  Activa --> Activa: reintento con misma clave
  Activa --> Cancelada: cancelar
  Cancelada --> [*]
```

## Criterios de aceptación

- **Dado** un recurso de 100 €/noche, **cuando** se reserva de día 1 a día 4, **entonces** el total es 300 €.
- **Dado** un rango reservado, **cuando** otro se solapa, **entonces** lanza `NoDisponibleException`.
- **Dado** un rango adyacente (empieza el día que termina el otro), **entonces** está disponible.
- **Cuando** se repite `reservar` con la misma clave, **entonces** devuelve la misma reserva.
- **Dado** `PrecioTemporadaAlta`, **entonces** solo las noches en temporada llevan recargo.
- **Dado** un rango en temporada, **entonces** el solapamiento se calcula noche a noche.
- **Cuando** se cancela con ≥ 2 días de antelación, **entonces** se reembolsa el total; si no, la mitad.
- **Cuando** se cancela una reserva, **entonces** su rango vuelve a estar disponible.

## Punto de partida

- Completa `starter/reservas.dart`.
- Compara con `solucion/reservas.dart` y `lib/proyectos/reservas.dart`.
- Tests de referencia: `test/proyectos/proyecto_04_reservas_test.dart`.
