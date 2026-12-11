# 07 - Clases abstractas avanzadas y sealed

## Objetivo
Modelar contratos y jerarquías cerradas con clases abstractas, interfaces implícitas y `sealed` (Dart 3).

## Conceptos clave
- **Clase abstracta**: define contrato + comportamiento compartido.
- **Interfaz implícita**: cualquier clase puede usarse como interfaz con `implements`.
- **`sealed`**: jerarquía cerrada; permite exhaustividad en `switch`.
- **Pattern matching**: manejar variantes de forma segura y expresiva.

## Diagrama

```mermaid
classDiagram
  class MetodoPago {
    <<abstract>>
    +nombre: String
    +validar() bool
    +procesar(monto) String
  }
  class Reembolsable {
    <<interface>>
    +reembolsar(monto) String
  }
  class ResultadoPago {
    <<sealed>>
  }
  class PagoExitoso
  class PagoFallido
  ResultadoPago <|-- PagoExitoso
  ResultadoPago <|-- PagoFallido
  MetodoPago <|-- TarjetaCredito
  MetodoPago <|-- BilleteraDigital
  Reembolsable <|.. TarjetaCredito
```

## Ejemplo
`ejemplo.dart` combina clase abstracta + interfaz implícita y un resultado `sealed` evaluado con `switch` exhaustivo.

```bash
dart run modules/07-clases-abstractas-sealed/ejemplo.dart
```
