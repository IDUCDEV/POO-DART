# Proyecto 06 — Capstone guiado: dominio bancario

## Contexto

Este es el proyecto integrador final. Debes construir un pequeño **núcleo bancario** aplicando todo lo aprendido: value objects, `sealed` para estados y eventos, reglas de negocio, errores de dominio, patrones Strategy/Observer según necesidad, idempotencia y serialización JSON.

El dominio de referencia es bancario, pero puedes adaptarlo a otro (facturación, seguros, logística…) manteniendo los mismos conceptos.

## Opciones de dominio

Elige **una** y documenta tu decisión en un mini-ADR:

1. **Bancario (recomendado)**: cuentas, depósitos, retiros, transferencias con comisión y estados de cuenta.
2. **Facturación**: facturas, líneas, impuestos, pagos y notas de crédito.
3. **Logística**: envíos, estados, tarifas por zona y reintentos idempotentes.

El resto del enunciado describe el dominio bancario de referencia.

## Casos de uso

1. Registrar cuentas con titular y saldo inicial.
2. Depositar y retirar dinero validando montos y saldo.
3. Bloquear, reactivar y cerrar cuentas respetando su estado.
4. Transferir entre cuentas aplicando una `ComisionPolicy`.
5. Evitar transferencias duplicadas con una clave de idempotencia.
6. Consultar el historial de movimientos de una cuenta.
7. Serializar y reconstruir movimientos de forma polimórfica.

## Reglas de negocio

- El monto de una operación debe ser positivo.
- No se retira más que el saldo disponible.
- Una cuenta bloqueada o cerrada no permite depósitos, retiros ni transferencias.
- Solo se cierra una cuenta con saldo cero.
- Una transferencia no puede tener la misma cuenta como origen y destino.
- El saldo de origen debe cubrir `monto + comisión`.
- Repetir una transferencia con la misma clave devuelve el movimiento original sin mover saldo.
- Los movimientos se serializan con un discriminador `tipo`; datos inválidos lanzan `FormatException`.

## Mini-ADR (decisiones de referencia)

> **ADR-001 — Modelar dinero en centavos**
> Contexto: los `double` acumulan errores. Decisión: `Dinero(centavos, moneda)` inmutable con igualdad estructural. Consecuencia: operaciones exactas y comparables.

> **ADR-002 — Estados de cuenta con `sealed`**
> Decisión: `EstadoCuenta` sellado (`activa`, `bloqueada`, `cerrada`). Consecuencia: los `switch` son exhaustivos y el compilador ayuda a no olvidar casos.

> **ADR-003 — Comisiones con Strategy**
> Decisión: `ComisionPolicy` con `SinComision`, `ComisionFija` y `ComisionPorcentaje`. Consecuencia: se cambia la comisión sin tocar el servicio.

> **ADR-004 — Idempotencia en memoria**
> Decisión: un mapa `clave → Movimiento` en el servicio. Consecuencia: los reintentos no duplican operaciones; en producción se persistiría con la transacción.

## Modelo (diagrama de clases)

```mermaid
classDiagram
  class ServicioBancario {
    +registrarCuenta(Cuenta)
    +cuenta(CuentaId) Cuenta
    +depositar(CuentaId, Dinero) Deposito
    +retirar(CuentaId, Dinero) Retiro
    +transferir(origen, destino, monto, clave) Transferencia
    +historialDe(CuentaId) List~Movimiento~
  }
  class Cuenta {
    +CuentaId id
    +String titular
    +Dinero saldo
    +EstadoCuenta estado
    +depositar(Dinero)
    +retirar(Dinero)
    +bloquear()
    +activar()
    +cerrar()
  }
  class EstadoCuenta {
    <<sealed>>
  }
  class CuentaActiva
  class CuentaBloqueada
  class CuentaCerrada
  class Movimiento {
    <<sealed>>
    +String id
    +DateTime fecha
    +Dinero monto
    +toJson()
    +fromJson()
  }
  class Deposito
  class Retiro
  class Transferencia
  class ComisionPolicy {
    <<interface>>
    +calcular(Dinero) Dinero
  }
  class SinComision
  class ComisionFija
  class ComisionPorcentaje
  ServicioBancario o-- Cuenta
  ServicioBancario o-- Movimiento
  Cuenta --> EstadoCuenta
  EstadoCuenta <|-- CuentaActiva
  EstadoCuenta <|-- CuentaBloqueada
  EstadoCuenta <|-- CuentaCerrada
  Movimiento <|-- Deposito
  Movimiento <|-- Retiro
  Movimiento <|-- Transferencia
  ServicioBancario --> ComisionPolicy
  ComisionPolicy <|.. SinComision
  ComisionPolicy <|.. ComisionFija
  ComisionPolicy <|.. ComisionPorcentaje
```

## Estados de la cuenta

```mermaid
stateDiagram-v2
  [*] --> Activa
  Activa --> Bloqueada: bloquear
  Bloqueada --> Activa: activar
  Activa --> Cerrada: cerrar (saldo 0)
  Bloqueada --> Cerrada: cerrar (saldo 0)
  Cerrada --> [*]
```

## Flujo de transferencia con idempotencia

```mermaid
sequenceDiagram
  actor C as Cliente
  participant S as ServicioBancario
  participant O as Cuenta origen
  participant D as Cuenta destino
  participant P as ComisionPolicy
  C->>S: transferir(origen, destino, monto, clave)
  alt clave ya usada
    S-->>C: Transferencia original
  else nueva
    S->>P: calcular(monto)
    P-->>S: comisión
    S->>O: retirar(monto + comisión)
    S->>D: depositar(monto)
    S-->>C: Transferencia
  end
```

## Criterios de aceptación

- **Dado** un depósito de 500 sobre saldo 1000, **entonces** el saldo es 1500.
- **Cuando** se retira más que el saldo, **entonces** lanza `SaldoInsuficienteException`.
- **Cuando** se opera sobre una cuenta bloqueada, **entonces** lanza `CuentaNoOperativaException`.
- **Dado** un saldo de 100 y una comisión del 10 %, **cuando** se transfieren 100, **entonces** falla porque se requieren 110.
- **Cuando** se repite una transferencia con la misma clave, **entonces** no se mueve saldo de nuevo.
- **Dado** un movimiento serializado, **cuando** se reconstruye, **entonces** conserva su tipo y campos.
- **Dado** un JSON corrupto o un `tipo` desconocido, **entonces** lanza `FormatException`.

## Punto de partida

- Completa `starter/capstone.dart` (los TODOs principales: `retirar`, `cerrar`, comisiones y `transferir`).
- Compara con `solucion/capstone.dart` y `lib/proyectos/capstone.dart`.
- Tests de referencia: `test/proyectos/proyecto_06_capstone_test.dart`.
