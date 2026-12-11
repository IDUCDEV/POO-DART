# 20 - Testing y dobles de prueba

## Objetivo
Escribir tests legibles y aislar la unidad bajo prueba usando fakes, stubs y spies construidos a mano.

## Conceptos clave
- **`test`/`group`**: agrupan casos y comparten nombre/estructura.
- **`setUp`/`tearDown`**: preparan y limpian estado por test.
- **Matchers**: `equals`, `isA`, `hasLength`, `throwsA`, `completion`, `emitsInOrder`.
- **AAA**: Arrange, Act, Assert; un test debe ser claro en sus tres fases.
- **Fake**: implementación simplificada y funcional de una dependencia.
- **Stub**: devuelve datos preparados; **spy**: registra llamadas para verificar interacción.
- **TDD**: rojo → verde → refactor, guiado por comportamiento observable.

## Diagrama

```mermaid
classDiagram
  class ServicioCarrito {
    +agregar(String, cantidad)
    +unidades
    +totalCentavos()
    +vaciar()
  }
  class RepositorioProductos {
    <<interface>>
    +buscarPorId(String) Producto?
  }
  class RepositorioFake {
    +int consultas
  }
  ServicioCarrito --> RepositorioProductos
  RepositorioProductos <|.. RepositorioFake
  note for RepositorioFake "Doble de prueba manual: datos en memoria + contador de llamadas"
```

## Ejemplo
`ejemplo.dart` usa un repositorio fake en memoria y verificaciones manuales para demostrar el servicio del carrito sin depender de una base de datos real.

```bash
dart run modules/20-testing-y-dobles-de-prueba/ejemplo.dart
```
