# 15 - Operadores y clases callable

## Objetivo
Dar a los objetos una sintaxis natural sobrecargando operadores y permitiendo que una instancia se invoque como una función.

## Conceptos clave
- **Sobrecarga de operadores**: `+`, `-`, `*`, `<`, `==`, `[]` se implementan como métodos `operator`.
- **`call()`**: convierte una instancia en invocable (`objeto(args)`).
- **Coherencia con igualdad**: si sobrecargas `==`, debes implementar `hashCode`.
- **Normalización**: un value object mantiene una representación canónica (fracciones reducidas, denominador positivo).
- **`compareTo` vs operadores**: `Comparable` da orden reutilizable; los operadores dan lectura matemática.

## Diagrama

```mermaid
classDiagram
  class Fraccion {
    +int numerador
    +int denominador
    +operator +(Fraccion) Fraccion
    +operator -(Fraccion) Fraccion
    +operator *(Fraccion) Fraccion
    +operator <(Fraccion) bool
    +operator [](int) int
    +call() double
    +compareTo(Fraccion) int
  }
  note for Fraccion "Se normaliza al construir: mcd y denominador positivo"
```

## Ejemplo
`ejemplo.dart` construye fracciones normalizadas, las suma y multiplica con operadores, las compara, accede a sus partes con `[]` y las evalúa como función con `call()`.

```bash
dart run modules/15-operadores-y-clases-callable/ejemplo.dart
```
