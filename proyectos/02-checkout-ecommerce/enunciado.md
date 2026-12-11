# Proyecto 02 — Checkout e-commerce

## Contexto

Una tienda online necesita un servicio de checkout desacoplado de la interfaz. El carrito agrega productos de un repositorio, aplica una política de descuento y genera un pedido con un ciclo de vida (creado → pagado → enviado). Cada transición publica un evento de dominio que luego puede serializarse a JSON para auditoría o integraciones.

Este proyecto integra: value objects y operadores (`Dinero`), el patrón **Strategy** (descuentos), eventos `sealed` con JSON polimórfico y un flujo reactivo con `Stream`.

## Requisitos funcionales

1. `Carrito` agrega y quita productos por SKU consultando un `RepositorioProductos`.
2. Calcular unidades y subtotal del carrito.
3. Aplicar una `PoliticaDescuento` al crear el pedido (`SinDescuento`, `DescuentoPorcentaje`, `DescuentoFijo`).
4. `ServicioCheckout` crea pedidos, los cobra y los envía, validando el orden de transiciones.
5. Publicar eventos `PedidoCreado`, `PedidoPagado` y `PedidoEnviado` por un `Stream`.
6. Serializar y reconstruir los eventos con un discriminador `tipo`.

## Reglas de negocio

- No se agrega un SKU inexistente ni una cantidad ≤ 0.
- No se crea un pedido con el carrito vacío.
- El descuento nunca deja el total por debajo de cero.
- No se puede enviar un pedido que no fue pagado, ni pagar uno ya pagado.
- La dirección de envío no puede estar vacía.
- Los eventos se serializan de forma polimórfica; un `tipo` desconocido o un campo inválido lanza `FormatException`.

## Requisitos no funcionales

- Solo SDK de Dart (`dart:convert`, `dart:async`). Sin dependencias nuevas.
- Tests deterministas con `Stream` de eventos y `pumpEventQueue`.
- Limpio con `dart analyze` y verde con `dart test`.

## Modelo (diagrama de clases)

```mermaid
classDiagram
  class Carrito {
    +agregar(sku, cantidad)
    +quitar(sku, cantidad)
    +unidades int
    +lineas List~LineaCarrito~
    +subtotal() Dinero
  }
  class LineaCarrito {
    +Producto producto
    +int cantidad
    +subtotal Dinero
  }
  class Producto {
    +String sku
    +String nombre
    +Dinero precio
  }
  class RepositorioProductos {
    <<interface>>
    +buscarPorSku(sku) Producto?
  }
  class PoliticaDescuento {
    <<interface>>
    +aplicar(Dinero) Dinero
  }
  class SinDescuento
  class DescuentoPorcentaje
  class DescuentoFijo
  class ServicioCheckout {
    +crearPedido(Carrito) Pedido
    +pagar(Pedido)
    +enviar(Pedido, direccion)
    +eventos Stream~EventoPedido~
  }
  class Pedido {
    +String id
    +Dinero total
    +String estado
  }
  class EventoPedido {
    <<sealed>>
    +toJson()
    +fromJson()
  }
  class PedidoCreado
  class PedidoPagado
  class PedidoEnviado
  Carrito o-- LineaCarrito
  LineaCarrito --> Producto
  Carrito --> RepositorioProductos
  ServicioCheckout --> Carrito
  ServicioCheckout --> PoliticaDescuento
  ServicioCheckout --> Pedido
  ServicioCheckout --> EventoPedido
  EventoPedido <|-- PedidoCreado
  EventoPedido <|-- PedidoPagado
  EventoPedido <|-- PedidoEnviado
```

## Flujo de checkout

```mermaid
sequenceDiagram
  actor C as Cliente
  participant S as ServicioCheckout
  participant R as RepositorioProductos
  participant P as PoliticaDescuento
  C->>S: crearPedido(carrito)
  S->>R: buscarPorSku(sku)
  R-->>S: Producto
  S->>P: aplicar(subtotal)
  P-->>S: Dinero (descuento)
  S-->>C: Pedido(creado)
  S-->>C: evento PedidoCreado
  C->>S: pagar(pedido)
  S-->>C: evento PedidoPagado
  C->>S: enviar(pedido, direccion)
  S-->>C: evento PedidoEnviado
```

## Ciclo de vida del pedido

```mermaid
stateDiagram-v2
  [*] --> creado: crearPedido
  creado --> pagado: pagar
  pagado --> enviado: enviar
  enviado --> [*]
```

## Criterios de aceptación

- **Dado** un carrito con 2×Teclado y 1×Mouse, **entonces** el subtotal es la suma correcta.
- **Dado** un descuento del 10 %, **entonces** el total es `subtotal − 10 %`.
- **Dado** un descuento fijo mayor que el subtotal, **entonces** el total es 0.
- **Cuando** se crea, paga y envía un pedido, **entonces** se emiten los tres eventos en orden.
- **Cuando** se intenta enviar antes de pagar, **entonces** lanza `EstadoPedidoInvalidoException`.
- **Dado** un evento serializado, **cuando** se reconstruye, **entonces** conserva su tipo y campos.

## Punto de partida

- Completa `starter/checkout.dart`.
- Compara con `solucion/checkout.dart` y `lib/proyectos/checkout.dart`.
- Tests de referencia: `test/proyectos/proyecto_02_checkout_test.dart`.
