# 16 - Genéricos avanzados

## Objetivo
Usar genéricos para modelar contratos reutilizables y type-safe, entendiendo límites, covarianza y resultados tipados.

## Conceptos clave
- **Bounds/constraints**: `<T extends Entidad>` limita qué tipos acepta el genérico y expone sus miembros.
- **Métodos genéricos**: `List<R> mapear<R>(R Function(T))` transforma sin perder tipo.
- **Typedefs genéricos**: alias reutilizables para firmas con parámetros de tipo.
- **Covarianza**: `List<int>` es subtipo de `List<num>`, pero mutar con un tipo incompatible falla en runtime (`TypeError`).
- **`Resultado<T>` sealed**: modela éxito/fallo de forma exhaustiva con pattern matching.
- **Funciones genéricas**: `agruparPor<T, K>` agrupa sin conocer los tipos concretos.

## Diagrama

```mermaid
classDiagram
  class Entidad {
    <<interface>>
    +String id
  }
  class Producto
  class Repositorio~T extends Entidad~ {
    -Map~String,T~ _items
    +agregar(T)
    +buscar(String) T?
    +filtrar(bool Function(T)) List~T~
    +mapear~R~(R Function(T)) List~R~
  }
  class Resultado~T~ {
    <<sealed>>
  }
  class Exito~T~
  class Fallo~T~
  Entidad <|.. Producto
  Repositorio --> Entidad
  Resultado <|-- Exito
  Resultado <|-- Fallo
```

## Ejemplo
`ejemplo.dart` crea un repositorio genérico de productos, transforma sus elementos, agrupa valores con una función genérica, resuelve un `Resultado` exhaustivo y demuestra el límite de la covarianza al mutar.

```bash
dart run modules/16-genericos-avanzados/ejemplo.dart
```
