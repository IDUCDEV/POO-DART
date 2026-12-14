# 22 - Inyección de dependencias y composición

## Objetivo

Construir objetos cuyas dependencias se reciben desde fuera, para poder sustituirlas por
fakes en tests y cambiar implementaciones sin tocar la lógica de negocio.

## Conceptos clave

- **Dependencia**: cualquier colaborador que un objeto necesita para trabajar.
- **Inyección por constructor**: las dependencias entran como parámetros y quedan en campos privados.
- **Composition root**: un único punto (`main` o un `crearApp`) decide qué implementaciones se cablean.
- **Contra la abstracción**: el servicio depende de interfaces, no de bases de datos ni de `print`.
- **Dependencias explícitas**: si no aparece en el constructor, no debería usarse dentro.

## Diagrama

```mermaid
classDiagram
  class ServicioBienvenida {
    -Reloj reloj
    -RepositorioUsuarios usuarios
    -Notificador notificador
    +saludar(String) String
  }
  class Reloj {
    <<interface>>
    +ahora() DateTime
  }
  class RepositorioUsuarios {
    <<interface>>
    +buscarPorId(String) Usuario
  }
  class Notificador {
    <<interface>>
    +enviar(String)
  }
  class RelojFijo
  class RepositorioUsuariosEnMemoria
  class NotificadorCaptura
  ServicioBienvenida --> Reloj
  ServicioBienvenida --> RepositorioUsuarios
  ServicioBienvenida --> Notificador
  Reloj <|.. RelojFijo
  RepositorioUsuarios <|.. RepositorioUsuariosEnMemoria
  Notificador <|.. NotificadorCaptura
```

`main` es el composition root: crea las implementaciones concretas y las pasa al
servicio. El servicio nunca sabe si el reloj es real o fijo, ni si el notificador
escribe en consola o guarda en memoria.

## Cuándo no usarlo

No introduzcas interfaces ni inyección para todo. Si una clase solo usa `dart:math` o un
`String`, inyectarlo añade ruido sin beneficio. La señal para inyectar es concreta:
necesitas sustituirlo en un test, cambiarlo por entorno o aislar una frontera
(red, disco, reloj, azar). Para un helper puro, una función de primer nivel es más simple.

## Errores comunes

- **Ocultar dependencias en globals o singletons**: el constructor queda limpio pero el
  test no puede aislar el colaborador. Si lo necesitas, pásalo igualmente por constructor.
- **Inyectar la implementación concreta**: `Servicio(RepositorioMySQL repo)` vuelve a
  acoplar. Depende del puerto, no del adaptador.
- **Construir dependencias dentro del servicio**: `final repo = RepositorioMySQL();`
  anula la inyección aunque el parámetro exista.
- **Service locator como caja negra**: `locator.get<Repo>()` esconde el grafo de
  dependencias y complica el análisis; en este repo no se usa.

## Autoevaluación

1. ¿Qué diferencia hay entre inyectar una interfaz y crear la implementación dentro?
2. ¿Dónde vive el composition root en una app con varios servicios?
3. ¿Por qué un `Reloj` inyectado hace determinista un test?
4. ¿Qué dependencia NO merece la pena inyectar y por qué?

## Ejemplo

`ejemplo.dart` cablea el mismo servicio con un reloj fijo, un repositorio en memoria y dos
notificadores distintos. El servicio no cambia entre ambos cableados.

```bash
dart run modules/22-inyeccion-dependencias-composicion/ejemplo.dart
```
