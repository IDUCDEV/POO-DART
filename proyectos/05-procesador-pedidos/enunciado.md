# Proyecto 05 — Procesador de pedidos concurrente

## Contexto

Un servicio recibe lotes de pedidos y debe calcular sus totales sin bloquear el hilo principal. Los productores pueden ser más rápidos que el consumidor, así que la cola de entrada está acotada: cuando se llena, el productor espera (**backpressure**) en lugar de crecer sin límite. El cálculo de cada pedido se delega a un **isolate**, y al final se agrega un `Reporte`.

Este proyecto integra: asincronía con `Future`, colas con contrapresión, `Isolate.run` y agregación determinista de resultados.

## Requisitos funcionales

1. Modelar `LineaPedido` (SKU, cantidad, precio unitario) y `Pedido` (id + líneas).
2. Validar líneas: SKU no vacío, cantidad positiva y precio no negativo.
3. Implementar `ColaConBackpressure<T>` FIFO y acotada:
   - `agregar` espera si está llena.
   - `tomar` espera si está vacía.
   - `cerrar` despierta a los consumidores y `tomar` devuelve `null`.
4. `ProcesadorPedidos.procesar` consume la cola y calcula cada total en un isolate.
5. Agregar un `Reporte` con pedidos, unidades, total y unidades por SKU.
6. El procesador debe respetar el orden de los pedidos.

## Reglas de negocio

- Un pedido sin líneas es inválido.
- Una cantidad ≤ 0 o un precio negativo es inválido.
- La cola nunca supera su capacidad: cuando está llena, el productor espera.
- El total del reporte es la suma de los totales individuales.
- Las unidades por SKU se acumulan en todos los pedidos.

## Requisitos no funcionales

- Solo SDK de Dart (`dart:async`, `dart:collection`, `dart:isolate`).
- Cálculo CPU en isolates; los tests usan cargas pequeñas para ser rápidos.
- Determinista: un único consumidor FIFO produce siempre el mismo reporte.
- Limpio con `dart analyze` y verde con `dart test`.

## Modelo (diagrama de clases)

```mermaid
classDiagram
  class Pedido {
    +String id
    +List~LineaPedido~ lineas
    +int unidades
  }
  class LineaPedido {
    +String sku
    +int cantidad
    +Dinero precioUnitario
    +int subtotalCentavos
  }
  class ColaConBackpressure~T~ {
    +int capacidad
    +int longitud
    +bool cerrada
    +agregar(T) Future~void~
    +tomar() Future~T?~
    +cerrar()
  }
  class ProcesadorPedidos {
    +int capacidadCola
    +procesar(List~Pedido~) Future~Reporte~
  }
  class Reporte {
    +int pedidos
    +int unidades
    +Dinero total
    +Map unidadesPorSku
    +toJson()
  }
  Pedido o-- LineaPedido
  ProcesadorPedidos --> ColaConBackpressure
  ProcesadorPedidos --> Reporte
  ProcesadorPedidos ..> totalCentavos : isolate
```

## Flujo con backpressure

```mermaid
sequenceDiagram
  participant P as Productor
  participant C as Cola
  participant W as Consumidor
  participant I as Isolate
  loop cada pedido
    P->>C: agregar(pedido)
    alt cola llena
      C-->>P: espera espacio
    end
    W->>C: tomar()
    C-->>W: pedido
    W->>I: Isolate.run(totalCentavos)
    I-->>W: centavos
  end
  P->>C: cerrar()
  W->>C: tomar()
  C-->>W: null
  W-->>P: Reporte agregado
```

## Estados de la cola

```mermaid
stateDiagram-v2
  [*] --> Abierta
  Abierta --> Abierta: agregar / tomar
  Abierta --> Cerrada: cerrar
  Cerrada --> Cerrada: tomar devuelve null
  Cerrada --> [*]
```

## Criterios de aceptación

- **Dado** un pedido 2×1000 + 1×2500, **entonces** su total en centavos es 4500.
- **Cuando** la cola (capacidad 1) está llena, **entonces** `agregar` no completa hasta que se hace `tomar`.
- **Cuando** se cierra la cola, **entonces** `tomar` devuelve los pendientes y luego `null`.
- **Dado** dos pedidos, **entonces** el reporte suma pedidos, unidades, total y unidades por SKU.
- **Dado** un pedido vacío o una cantidad 0, **entonces** lanza `ArgumentError`.
- **Dado** un lote vacío, **entonces** el reporte tiene todo a cero.

## Punto de partida

- Completa `starter/procesador_pedidos.dart`: la cola está resuelta; implementa `ProcesadorPedidos.procesar` y el trabajo en isolates.
- Compara con `solucion/procesador_pedidos.dart` y `lib/proyectos/procesador_pedidos.dart`.
- Tests de referencia: `test/proyectos/proyecto_05_procesador_pedidos_test.dart`.
