# 10 - Patrones de diseño

## Objetivo
Aplicar patrones clásicos en Dart con ejemplos pequeños: **Factory**, **Strategy** y **Observer**.

## Conceptos clave
- **Factory**: centraliza la creación de objetos según un tipo/entrada.
- **Strategy**: intercambia algoritmos en tiempo de ejecución.
- **Observer**: notifica cambios a múltiples suscriptores.

## Diagrama

```mermaid
classDiagram
  class Transporte {
    <<interface>>
    +entregar(destino) String
  }
  class TransporteFactory {
    +crear(tipo) Transporte
  }
  class EstrategiaPrecio {
    <<interface>>
    +calcular(base) double
  }
  class CalculadoraEnvio {
    -EstrategiaPrecio estrategia
    +total(base) double
  }
  class Observable {
    -observadores
    +suscribir(o)
    +notificar(msg)
  }
  TransporteFactory --> Transporte
  CalculadoraEnvio --> EstrategiaPrecio
  Observable --> Observador
```

## Ejemplo
`ejemplo.dart` crea transportes con factory, calcula costos con strategy y emite eventos con observer.

```bash
dart run modules/10-patrones-diseno/ejemplo.dart
```
