# 01 - Clases y objetos

## Concepto

Una **clase** es un molde que define atributos (estado) y métodos (comportamiento).  
Un **objeto** es una instancia concreta de esa clase, con sus propios valores.

- Clase: define *qué es* y *qué puede hacer*.
- Objeto: es una *entidad real* creada a partir de la clase.

## Diagrama

```mermaid
classDiagram
    class Persona {
        -String nombre
        -int edad
        +saludar() void
        +cumplirAnios() void
    }
    Persona <.. objeto_ana : instancia
    class objeto_ana {
        nombre = "Ana"
        edad = 20
    }
```

```text
+--------------------+        new         +--------------------+
|      Persona       |  --------------->  |   objeto: ana      |
|--------------------|                    |--------------------|
| - nombre: String   |                    | nombre = "Ana"     |
| - edad: int        |                    | edad = 20          |
|--------------------|                    |--------------------|
| + saludar()        |                    | saludar()          |
| + cumplirAnios()   |                    | cumplirAnios()     |
+--------------------+                    +--------------------+
        (clase/molde)                        (objeto/instancia)
```

## Ejemplo ejecutable

```bash
dart run modules/01-clases-objetos/ejemplo.dart
```

## Qué observar

- `Persona` define la estructura; `ana` y `luis` son objetos distintos.
- Cada objeto mantiene su propio estado (nombre/edad) aunque comparten comportamiento.
