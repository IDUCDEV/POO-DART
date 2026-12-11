# 05 - Abstracción e interfaces

## Concepto

La **abstracción** se enfoca en exponer *qué* hace un objeto y ocultar *cómo* lo hace.  
En Dart, una **clase abstracta** puede definir un contrato parcial y las **interfaces** (toda clase define una interfaz, o se usa `implements`) obligan a cumplir ese contrato.

- `abstract class`: no se instancia directamente; define métodos a implementar.
- `implements`: una clase se compromete a cumplir la interfaz.

## Diagrama

```mermaid
classDiagram
    class Notificable {
        <<interface>>
        +enviar(String mensaje) void
    }
    class CanalNotificacion {
        <<abstract>>
        +String destino
        +enviar(String mensaje) void
        +formatear(String mensaje) String
    }
    class EmailNotificacion {
        +enviar(String mensaje) void
    }
    class SmsNotificacion {
        +enviar(String mensaje) void
    }
    Notificable <|.. CanalNotificacion
    CanalNotificacion <|-- EmailNotificacion
    CanalNotificacion <|-- SmsNotificacion
```

```text
   <<interface>> Notificable
            |
            | implements
   <<abstract>> CanalNotificacion  (no instanciable)
       | formatear() comun
       | enviar()    abstracto
       +-----------+-----------+
                   |           |
         EmailNotificacion  SmsNotificacion
           (implementa)      (implementa)
```

## Ejemplo ejecutable

```bash
dart run modules/05-abstraccion-interfaces/ejemplo.dart
```

## Qué observar

- No se puede instanciar `CanalNotificacion` directamente.
- `EmailNotificacion` y `SmsNotificacion` implementan el contrato `enviar`.
- El código que usa `Notificable` no depende de los detalles de cada canal.
