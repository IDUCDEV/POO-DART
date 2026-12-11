# 02 - Encapsulamiento

## Concepto

El **encapsulamiento** consiste en ocultar el estado interno de un objeto y exponerlo solo a través de una interfaz controlada (métodos/getters).  
En Dart, un identificador que comienza con `_` es privado a la *biblioteca* (library), lo que permite proteger datos y validar cambios.

## Diagrama

```mermaid
classDiagram
    class CuentaBancaria {
        -String titular
        -double _saldo
        +double saldo
        +depositar(double monto) void
        +retirar(double monto) bool
    }
```

```text
        +---------------------------------+
        |        CuentaBancaria           |
        |---------------------------------|
        | - titular: String               |
        | - _saldo: double   (oculto)     |
        |---------------------------------|
        | + saldo (getter)                |
        | + depositar(monto)              |
        | + retirar(monto)                |
        +---------------------------------+
                 ^            ^
                 |            |
        acceso controlado   sin acceso directo a _saldo
```

## Ejemplo ejecutable

```bash
dart run modules/02-encapsulamiento/ejemplo.dart
```

## Qué observar

- `_saldo` no se modifica directamente desde fuera: se usa `depositar`/`retirar`.
- Las reglas (no depositar negativo, no retirar más del saldo) protegen el estado interno.
