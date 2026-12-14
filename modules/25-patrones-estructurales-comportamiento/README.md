# 25 - Patrones estructurales y de comportamiento

## Objetivo

Reconocer patrones que resuelven problemas concretos de composición y comportamiento, y
decidir con criterio cuándo no aplicarlos.

## Conceptos clave

- **Builder**: construye un objeto complejo paso a paso y valida al final.
- **Decorator**: envuelve un objeto para añadir comportamiento sin modificar su tipo base.
- **Adapter**: traduce la interfaz de un colaborador existente a la que espera tu código.
- **Command**: encapsula una acción como objeto, con `ejecutar` y `deshacer`.
- **Specification**: combina reglas de negocio con `y`, `o` y `no`.
- **Regla general**: un patrón es una respuesta a una fuerza concreta, no un adorno.

## Diagrama

```mermaid
classDiagram
  class ConfiguracionPedido
  class ConfiguracionPedidoBuilder {
    +cliente(String)
    +producto(String)
    +descuento(int)
    +build() ConfiguracionPedido
  }
  class Precio {
    <<interface>>
    +calcular(ConfiguracionPedido) int
  }
  class PrecioBase
  class PrecioConDescuento
  class PrecioConEnvioExpress
  class ProveedorLegacy
  class AdaptadorProveedorLegacy
  class Command {
    <<interface>>
    +ejecutar()
    +deshacer()
  }
  class AgregarProductoCommand
  ConfiguracionPedidoBuilder ..> ConfiguracionPedido
  Precio <|.. PrecioBase
  Precio <|.. PrecioConDescuento
  Precio <|.. PrecioConEnvioExpress
  Precio <|.. AdaptadorProveedorLegacy
  PrecioConDescuento --> Precio
  PrecioConEnvioExpress --> Precio
  AdaptadorProveedorLegacy --> ProveedorLegacy
  Command <|.. AgregarProductoCommand
```

## Cuándo no usarlo

| Patrón | Úsalo cuando | No lo uses cuando |
|---|---|---|
| Builder | Hay muchos parámetros opcionales o pasos obligatorios | El constructor tiene 2-3 argumentos claros |
| Decorator | Necesitas combinar comportamientos en cualquier orden | Solo hay una variante fija o ya existe herencia simple |
| Adapter | Integras una API que no puedes cambiar | Ya controlas ambos lados y puedes unificar la interfaz |
| Command | Necesitas undo, cola, auditoría o macros | Solo llamas a un método una vez |
| Specification | Las reglas se combinan y reutilizan | La condición cabe en un `if` legible |

Si el patrón añade dos clases y un nivel de indirección para un caso único, probablemente
sea sobreingeniería. Mide el coste de lectura, no solo la elegancia.

## Errores comunes

- **Builder que no valida**: `build()` devuelve objetos a medio construir.
- **Decorador que rompe el contrato**: añade efectos que el tipo base no promete.
- **Adapter que filtra detalles**: expone métodos del sistema legacy en la interfaz nueva.
- **Command sin simetría**: `ejecutar` y `deshacer` no son inversos y el estado se corrompe.
- **Catálogo de patrones**: aplicar cinco patrones a un problema que pedía una función.

## Autoevaluación

1. ¿Qué ventaja aporta un builder frente a un constructor con diez parámetros?
2. ¿En qué se diferencia un decorator de un adapter?
3. ¿Qué debe cumplir `deshacer` para que un command sea seguro?
4. ¿Cuándo una especificación es mejor que un `bool` calculado en el servicio?

## Ejemplo

`ejemplo.dart` construye una configuración de pedido con builder, calcula el precio con
decoradores, adapta un proveedor legacy y ejecuta/deshace un command sobre un carrito.

```bash
dart run modules/25-patrones-estructurales-comportamiento/ejemplo.dart
```
