# 14 - Igualdad, inmutabilidad y value objects

## Objetivo
Dominar el contrato de igualdad de Dart y construir objetos de valor inmutables que se comporten correctamente como claves de colecciones.

## Conceptos clave
- **Identidad vs igualdad**: `identical(a, b)` compara referencias; `a == b` compara valor según tu implementación.
- **Contrato `==`/`hashCode`**: dos objetos iguales MUST tener el mismo `hashCode`; se implementan juntos.
- **`Object.hash`/`Object.hashAll`**: combinan varios campos en un hash estable.
- **Inmutabilidad**: campos `final` y colecciones expuestas con `List.unmodifiable` evitan cambios accidentales.
- **`copyWith`**: crea una copia con cambios sin mutar el original.
- **`Comparable`**: define un orden natural (`compareTo`) reutilizable por `sort`.
- **Value objects como claves**: un objeto con igualdad estructural funciona en `Set` y como clave de `Map`.

## Diagrama

```mermaid
classDiagram
  class Dinero {
    +int centavos
    +String moneda
    +operator +(Dinero) Dinero
    +compareTo(Dinero) int
    +copyWith(...) Dinero
  }
  class Direccion {
    +String calle
    +String ciudad
    +List~String~ etiquetas
    +copyWith(...) Direccion
  }
  note for Dinero "== y hashCode combinan centavos + moneda"
  note for Direccion "etiquetas se expone como List.unmodifiable"
```

## Ejemplo
`ejemplo.dart` compara identidad e igualdad, deduplica en un `Set`, ordena con `Comparable`, copia una dirección y demuestra que su lista es inmutable.

```bash
dart run modules/14-igualdad-inmutabilidad-value-objects/ejemplo.dart
```
