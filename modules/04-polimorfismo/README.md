# 04 - Polimorfismo

## Concepto

El **polimorfismo** permite tratar objetos de distintas clases de forma uniforme a través de una interfaz común, mientras cada objeto responde con su propio comportamiento.  
En este ejemplo, una misma llamada a `area()` produce resultados diferentes según la figura.

## Diagrama

```mermaid
classDiagram
    class Figura {
        <<abstract>>
        +String nombre
        +area() double
        +describir() void
    }
    class Circulo {
        +double radio
        +area() double
    }
    class Rectangulo {
        +double base
        +double altura
        +area() double
    }
    Figura <|-- Circulo
    Figura <|-- Rectangulo
```

```text
           +----------------------+
           |      Figura          |  (tipo comun)
           |----------------------|
           | + area()             |
           +----------+-----------+
                      |
         +------------+------------+
         |                         |
+--------+--------+     +----------+---------+
|    Circulo      |     |    Rectangulo      |
|-----------------|     |--------------------|
| area() = pi*r^2 |     | area() = base*alt  |
+-----------------+     +--------------------+
   misma llamada  -------->  distinto resultado
```

## Ejemplo ejecutable

```bash
dart run modules/04-polimorfismo/ejemplo.dart
```

## Qué observar

- La lista es de tipo `Figura`, pero contiene `Circulo` y `Rectangulo`.
- Al iterar y llamar `area()`, cada objeto ejecuta su propia implementación.
