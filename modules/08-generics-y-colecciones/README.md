# 08 - Generics y Colecciones

## Objetivo
Usar **generics** para crear código reutilizable y type-safe, y procesar datos con colecciones/iterables.

## Conceptos clave
- **Generics (`<T>`)**: clases y métodos parametrizados por tipo.
- **Constraints (`extends`)**: restringen el tipo genérico.
- **Colecciones/Iterables**: `List`, `map`, `where`, `fold`, `reduce`.
- **Inmutabilidad práctica**: exponer lecturas seguras (`List.unmodifiable`).

## Diagrama

```mermaid
classDiagram
  class ItemInventario {
    <<abstract>>
    +id: String
    +nombre: String
    +precio: double
    +cantidad: int
  }
  class Producto
  class RepositorioInventario~T extends ItemInventario~ {
    -_items: Map~String,T~
    +agregar(item)
    +buscarPorId(id) T?
    +filtrar(condicion) List~T~
    +valorTotal() double
  }
  ItemInventario <|-- Producto
  RepositorioInventario --> ItemInventario
```

## Ejemplo
`ejemplo.dart` implementa un repositorio genérico y calcula reportes con `where`, `map` y `fold`.

```bash
dart run modules/08-generics-y-colecciones/ejemplo.dart
```
