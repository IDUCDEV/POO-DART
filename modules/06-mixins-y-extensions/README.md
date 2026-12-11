# 06 - Mixins y Extensions

## Objetivo
Reutilizar comportamiento sin herencia múltiple usando **mixins**, y agregar APIs expresivas a tipos existentes con **extensions**.

## Conceptos clave
- **Mixin**: bloque reutilizable de comportamiento (`mixin` / `with`).
- **Restricción `on`**: limita qué clases pueden usar el mixin.
- **Extension**: añade métodos/getters a un tipo sin modificar su clase original.
- **Composición de comportamiento**: combinar capacidades (ej. registrar auditoría) en distintas clases.

## Diagrama

```mermaid
classDiagram
  class Identificable {
    <<abstract>>
    +id: String
  }
  class Auditable {
    <<mixin>>
    +logs: List~String~
    +registrar(evento)
  }
  class Usuario {
    +nombre: String
  }
  class Pedido {
    +total: double
  }
  Identificable <|-- Usuario
  Identificable <|-- Pedido
  Auditable <.. Usuario : with
  Auditable <.. Pedido : with

  class StringSlugExtension {
    <<extension>>
    +toSlug()
  }
```

## Ejemplo
`ejemplo.dart` define un mixin `Auditable` con `on Identificable`, lo aplica a dos clases distintas y usa una extension para generar slugs.

```bash
dart run modules/06-mixins-y-extensions/ejemplo.dart
```
