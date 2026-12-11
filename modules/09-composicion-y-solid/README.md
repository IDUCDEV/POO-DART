# 09 - Composición y SOLID

## Objetivo
Diseñar código flexible usando **composición sobre herencia** y aplicar principios **SOLID** en ejemplos pequeños.

## Conceptos clave
- **Composición**: un objeto delega comportamiento a colaboradores.
- **SRP**: cada clase tiene una responsabilidad clara.
- **OCP/DIP**: depender de abstracciones para extender sin modificar el núcleo.
- **LSP/ISP**: contratos pequeños y sustituibles.

## Diagrama

```mermaid
classDiagram
  class CalculadoraPrecio {
    -ReglaPrecio regla
    +calcular(subtotal) double
  }
  class ReglaPrecio {
    <<interface>>
    +aplicar(subtotal) double
  }
  class SinDescuento
  class DescuentoPorcentaje
  class Notificador {
    <<interface>>
    +enviar(mensaje)
  }
  class NotificadorConsola
  class ServicioCheckout {
    -CalculadoraPrecio calculadora
    -Notificador notificador
    +checkout(subtotal) double
  }
  ReglaPrecio <|.. SinDescuento
  ReglaPrecio <|.. DescuentoPorcentaje
  Notificador <|.. NotificadorConsola
  ServicioCheckout --> CalculadoraPrecio
  ServicioCheckout --> Notificador
  CalculadoraPrecio --> ReglaPrecio
```

## Ejemplo
`ejemplo.dart` muestra un checkout compuesto por reglas de precio y notificador intercambiables.

```bash
dart run modules/09-composicion-y-solid/ejemplo.dart
```
