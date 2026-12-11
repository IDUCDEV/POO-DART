# 03 - Herencia

## Concepto

La **herencia** permite crear una clase nueva (subclase) a partir de otra existente (superclase), reutilizando y extendiendo su comportamiento.  
La subclase "es un" tipo de la superclase y puede añadir o especializar miembros.

## Diagrama

```mermaid
classDiagram
    class Animal {
        +String nombre
        +comer() void
    }
    class Perro {
        +String raza
        +ladrar() void
    }
    class Gato {
        +bool indoor
        +maullar() void
    }
    Animal <|-- Perro
    Animal <|-- Gato
```

```text
              +-----------------+
              |     Animal      |
              |-----------------|
              | nombre          |
              | comer()         |
              +--------+--------+
                       |
          +------------+------------+
          |                         |
+---------+--------+      +---------+--------+
|      Perro       |      |       Gato       |
|------------------|      |------------------|
| raza             |      | indoor           |
| ladrar()         |      | maullar()        |
+------------------+      +------------------+
   (hereda de Animal)        (hereda de Animal)
```

## Ejemplo ejecutable

```bash
dart run modules/03-herencia/ejemplo.dart
```

## Qué observar

- `Perro` y `Gato` heredan `nombre` y `comer()` de `Animal`.
- Cada subclase agrega comportamiento propio (`ladrar`, `maullar`).
