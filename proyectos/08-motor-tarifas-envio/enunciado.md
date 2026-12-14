# Proyecto 08 — Motor de tarifas de envío

## Contexto

Una empresa de logística necesita cotizar envíos sin lanzar excepciones por datos del usuario. El frontend enviará pesos, direcciones y códigos postales sin validar; el motor debe devolver **errores como valores** para que la interfaz decida qué mostrar. Además, las reglas de cobertura deben poder combinarse y el precio debe poder enriquecerse con recargos sin tocar la calculadora.

Este proyecto integra: `Result` sellado, **invariantes con smart constructors**, **especificaciones combinables**, **decoradores** y un caso de uso que compone todo.

## Requisitos funcionales

1. Implementar `Result<T>` con `Ok` y `Err` y las operaciones `map`, `flatMap`, `getOrElse` y `fold`.
2. Modelar `Fallo` con `codigo`, `mensaje` y `campo` opcional.
3. Validar `Peso` (positivo y máximo 50 kg) y `Direccion` (calle no vacía y CP de 5 dígitos) con smart constructors que devuelven `Result`.
4. Implementar `Especificacion<T>` con `y`, `o`, `no` y las especificaciones `PesoMaximo`, `ZonaPermitida`, `EsExpress`, `EsAsegurado` y `Predicado`.
5. Calcular la tarifa con `CalculadoraTarifa`: base por zona, precio por kilo facturable y recargo express.
6. Permitir decoradores de precio (`CombustibleDecorador`, `SeguroDecorador`) aplicados en orden.
7. Rechazar zonas fuera de cobertura con `Err('fuera_cobertura')`.
8. Implementar `ServicioEnvios.cotizar` con datos primitivos y devolver `Result<Cotizacion>`.

## Reglas de negocio

- Un peso de 0 g o negativo es `peso_invalido`; más de 50 000 g es `peso_excesivo`.
- Los kilos facturables se redondean hacia arriba: 1500 g son 2 kg.
- Una calle vacía es `calle_vacia`; un CP que no tenga 5 dígitos es `cp_invalido`.
- La cobertura por defecto incluye centro, norte y sur; internacional queda fuera.
- La tarifa base es: centro 4,95 €, norte 5,95 €, sur 6,95 € e internacional 14,95 €.
- Cada kilo facturable cuesta 0,75 €; express suma 3,50 €.
- El seguro solo se aplica si el envío está asegurado y suma un 2 % del precio actual.
- El combustible suma 1,20 € fijos.
- Ninguna entrada inválida lanza excepciones: se devuelve `Err` con un código estable.

## Requisitos no funcionales

- Solo SDK de Dart. Sin dependencias nuevas.
- Los tests no deben usar `try/catch` para validar datos: usan `Result`.
- Limpio con `dart analyze`, verde con `dart test` y verificable con el script del starter.

## Modelo

```mermaid
classDiagram
  class Result~T~ {
    <<sealed>>
    +esOk bool
    +fallo Fallo
    +map(f) Result
    +flatMap(f) Result
    +getOrElse(alterno) T
    +fold(ok, err) R
  }
  class Ok~T~ {
    +T valor
  }
  class Err~T~ {
    +Fallo fallo
  }
  class Peso {
    +int gramos
    +kilosFacturables int
    +crear(gramos) Result~Peso~
  }
  class Direccion {
    +String calle
    +String codigoPostal
    +Zona zona
    +crear(...) Result~Direccion~
  }
  class Envio {
    +Direccion destino
    +Peso peso
    +bool express
    +bool asegurado
  }
  class Especificacion~T~ {
    <<abstract>>
    +es(valor) bool
    +y(otra) Especificacion
    +o(otra) Especificacion
    +no() Especificacion
  }
  class CalculadoraTarifa {
    +calcular(Envio) Result~Dinero~
  }
  class DecoradorPrecio {
    <<interface>>
    +aplicar(Envio, Dinero) Dinero
  }
  class ServicioEnvios {
    +cotizar(...) Result~Cotizacion~
  }
  Result <|-- Ok
  Result <|-- Err
  ServicioEnvios --> CalculadoraTarifa
  CalculadoraTarifa --> Especificacion
  CalculadoraTarifa --> DecoradorPrecio
  Envio --> Peso
  Envio --> Direccion
  Peso ..> Result
  Direccion ..> Result
```

## Flujo de cotización sin excepciones

```mermaid
flowchart TD
  A["cotizar(peso, calle, cp, zona)"] --> B["Peso.crear"]
  B -->|Err| E["devolver Err"]
  B -->|Ok| C["Direccion.crear"]
  C -->|Err| E
  C -->|Ok| D["construir Envio"]
  D --> F["CalculadoraTarifa.calcular"]
  F -->|fuera de cobertura| E
  F -->|Ok precio| G["Cotizacion"]
```

## Composición de reglas y precio

```mermaid
flowchart LR
  P["PesoMaximo(2000)"] --> Y["y"]
  Z["ZonaPermitida(centro, norte)"] --> Y
  Y --> E{"¿cumple el envío?"}
  E -->|sí| T["tarifa base + kilos + express"]
  E -->|no| X["Err fuera_cobertura"]
  T --> C1["CombustibleDecorador"]
  C1 --> C2["SeguroDecorador"]
  C2 --> O["Ok Dinero"]
```

## Criterios de aceptación

- **Dado** un peso de 0 g, **cuando** se crea, **entonces** devuelve `Err('peso_invalido')`.
- **Dado** un envío de 1500 g al centro, **entonces** paga 2 kg: 6,45 €.
- **Dado** el mismo envío con express, **entonces** el total es 9,95 €.
- **Dado** un envío asegurado con combustible y seguro, **entonces** el total es 7,80 €.
- **Dado** un CP de 4 dígitos, **cuando** se cotiza, **entonces** devuelve `Err('cp_invalido')` sin lanzar.
- **Dado** un envío internacional con la cobertura por defecto, **entonces** devuelve `Err('fuera_cobertura')`.
- **Cuando** se combinan especificaciones con `y`, `o` y `no`, **entonces** respetan la lógica booleana.
- **Cuando** `map` o `flatMap` reciben un `Err`, **entonces** conservan el primer fallo y no ejecutan el resto.

## Punto de partida

- Completa `starter/tarifas.dart`.
- Verifica tu entrega con `dart run proyectos/08-motor-tarifas-envio/starter/verificar_starter.dart`.
- Compara con `solucion/tarifas.dart` y `lib/proyectos/tarifas.dart`.
- Tests de referencia: `test/proyectos/proyecto_08_tarifas_test.dart`.
