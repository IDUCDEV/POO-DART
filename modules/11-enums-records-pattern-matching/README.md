# 11 - Enums, Records y Pattern Matching

## Objetivo
Modelar estados con **enums con comportamiento**, agrupar datos con **records** y usar **pattern matching** para lógica declarativa.

## Conceptos clave
- **Enums enriquecidos**: campos, constructor y métodos.
- **Records**: valores agrupados sin crear clases boilerplate.
- **Pattern matching / switch expressions**: desestructuración y exhaustividad.
- **Guardas (`when`)**: condiciones adicionales en patrones.

## Diagrama

```mermaid
flowchart LR
  A[Pedido] --> B[EstadoPedido enum]
  A --> C[(subtotal, impuesto) record]
  C --> D[calcularTotal]
  B --> E[switch expression]
  E --> F[mensaje de estado]
```

## Ejemplo
`ejemplo.dart` modela estados de pedido con enum y calcula totales con records + pattern matching.

```bash
dart run modules/11-enums-records-pattern-matching/ejemplo.dart
```
