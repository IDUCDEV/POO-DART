# 23 - Arquitectura por capas, puertos y adaptadores

## Objetivo

Separar reglas de negocio de detalles de infraestructura mediante capas y puertos, para
que el núcleo se pueda probar y cambiar sin depender de disco, red o consola.

## Conceptos clave

- **Dominio**: tipos y reglas que no saben nada de almacenamiento ni de UI.
- **Aplicación**: casos de uso que orquestan el dominio y hablan con puertos.
- **Infraestructura**: adaptadores concretos (memoria, API, base de datos, consola).
- **Puerto**: interfaz que declara lo que la aplicación necesita del exterior.
- **Adaptador**: implementación del puerto en una tecnología concreta.
- **Dirección de dependencia**: infraestructura depende de aplicación; nunca al revés.
- **Composition root**: el único lugar que conoce implementaciones concretas.

## Diagrama

```mermaid
flowchart TB
  subgraph Infraestructura
    A[RepositorioTareasEnMemoria]
    B[RepositorioTareasConLog]
  end
  subgraph Aplicación
    C[ServicioTareas]
    P[[RepositorioTareas]]
  end
  subgraph Dominio
    D[Tarea]
  end
  A -.-> P
  B -.-> P
  C --> P
  C --> D
```

La flecha de `ServicioTareas` apunta al puerto, no a los adaptadores. Cambiar de memoria
a un archivo o a una API solo requiere un adaptador nuevo y un cableado distinto.

## Cuándo no usarlo

No añadas capas a un script de 50 líneas ni a un ejercicio sin infraestructura real. Si
solo hay una implementación y no prevés sustituirla ni testearla por separado, un
`ServicioTareas` con un `List<Tarea>` dentro puede ser suficiente. La señal para separar
es la aparición de una frontera externa o la necesidad de probar reglas sin esa frontera.

## Errores comunes

- **Dominio que importa infraestructura**: si `Tarea` conoce SQL o HTTP, la capa no existe.
- **Caso de uso que instancia el adaptador**: pierdes la sustitución y la prueba aislada.
- **Puerto con detalles**: un método `guardarEnMySQL` filtra la tecnología al núcleo.
- **Anemia total**: si todos los métodos viven en el servicio y los tipos son solo datos,
  las invariantes quedan dispersas; coloca en el dominio lo que siempre debe cumplirse.

## Autoevaluación

1. ¿Qué capa debe cambiar si mañana se guarda en SQLite en vez de memoria?
2. ¿Por qué el puerto pertenece a la aplicación y no a infraestructura?
3. ¿Qué prueba demuestra que el caso de uso no depende del adaptador?
4. ¿Cuándo es razonable saltarse las capas?

## Ejemplo

`ejemplo.dart` modela tareas, un puerto de repositorio y dos adaptadores. El servicio de
tareas se prueba con el adaptador en memoria y con un adaptador que registra cada guardado.

```bash
dart run modules/23-arquitectura-capas-puertos-adaptadores/ejemplo.dart
```
