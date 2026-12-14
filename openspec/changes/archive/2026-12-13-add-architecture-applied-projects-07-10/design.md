# Design

## Context

Ver `proposal.md`. La restricción que gobierna el diseño es **aditiva**: no se toca `proyectos/01-06`, `lib/proyectos/` existente, `test/proyectos/` existente, `README.md` ni el cambio `add-architecture-modules-22-25`.

Estado actual relevante:

- `dart analyze` limpio y `dart test` en verde (157 tests).
- Los proyectos 01-06 validan la solución de referencia de `lib/proyectos/`; el `starter/` no se verifica.
- Los módulos 22-25 ya existen y sus prácticas usan el patrón `entrega.dart` + `verificar_entrega.dart`.
- `pubspec.yaml` solo declara `test` como dependencia de desarrollo; no hay dependencias de runtime.

## Goals / Non-Goals

**Goals:**

- Añadir cuatro proyectos aplicados 07-10 con la misma convención que 01-06.
- Que cada proyecto integre de verdad las ideas de 22-25 y no repita el capstone de dominio del 06.
- Cerrar el bucle de verificación del `starter` en 07, 08 y 10.
- Mantener un contrato compartido en 09 que corra contra legacy y refactor.
- Verificar automáticamente que el dominio del capstone no depende de infraestructura.

**Non-Goals:**

- Reescribir o migratear 01-06 a verificadores de starter.
- Introducir `mocktail`, `get_it`, `fpdart` u otra dependencia.
- Añadir UI, HTTP real, base de datos real o servicios externos.
- Editar `README.md`; el índice nuevo vive en `docs/PROYECTOS-EXTENDIDOS.md`.

## Decisions

### D1. Capacidad nueva `architecture-applied-projects`

Se declara como spec nueva, no como delta de `applied-projects`. Alternativa descartada: extender `applied-projects`; archivar el cambio reescribiría requisitos existentes.

### D2. Estructura por proyecto

```text
proyectos/NN-nombre/
  enunciado.md
  rubrica.md
  starter/<api>.dart        # TODOs (07, 08, 10) o legacy funcional (09)
  solucion/<api>.dart       # demo ejecutable
lib/proyectos/<api>.dart    # API de referencia importable
test/proyectos/proyecto_NN_<api>_test.dart
```

Los proyectos 07, 08 y 10 añaden `starter/verificar_starter.dart`, ejecutable con `dart run`, que importa el starter por ruta relativa y comprueba la entrega del estudiante sin modificar `dart test`.

### D3. Proyecto 07 — puertos, adaptadores y composition root

`lib/proyectos/suscripciones.dart` define:

- Puertos: `Reloj`, `PasarelaPago`, `RepositorioSuscripciones`, `Notificador`.
- Dominio: `Dinero`, `Plan`, `Suscripcion`, `EstadoSuscripcion`, `SuscripcionException`.
- Caso de uso: `ServicioSuscripciones` con `alta`, `renovar`, `cancelar` y `vencidas`, dependiente solo de los puertos.
- Adaptadores en memoria: `RelojFijo`, `PasarelaEnMemoria`, `RepositorioSuscripcionesEnMemoria`, `NotificadorEnMemoria`.
- Composition root: `ContenedorSuscripciones.produccion(...)` y `ContenedorSuscripciones.pruebas(...)`.

La demo cambia adaptadores sin tocar el servicio. El starter mantiene la API con TODO y compila.

### D4. Proyecto 08 — `Result`, invariantes, especificaciones y decoradores

`lib/proyectos/tarifas.dart` define:

- `Result<T>` sellado (`Ok`, `Err`) con `map`, `flatMap`, `getOrElse` y `fold`.
- `Fallo` con `codigo` y `mensaje`; códigos estables para los tests.
- Value objects con smart constructors: `Peso.crear`, `Dimensiones.crear`, `Direccion.crear`.
- `Especificacion<T>` con `es`, `y`, `o`, `no`; implementaciones de peso, zona y express.
- `DecoradorPrecio` (`SeguroDecorador`, `CombustibleDecorador`) que envuelven un `CalculadoraTarifa`.
- `CalculadoraTarifa.calcular(Envio)` devuelve `Result<Dinero>`; nunca lanza por datos inválidos.

Los tests usan `switch` exhaustivo sobre `Result` y comprueban que no hay excepciones en el camino de validación.

### D5. Proyecto 09 — contrato compartido y legacy funcional

`lib/proyectos/rescate_legacy.dart` define los tipos del contrato (`LineaFactura`, `Cliente`, `ResultadoFactura`, `FacturaException`) y la **implementación de referencia refactorizada** `MotorFacturacion`.

El `starter/legacy.dart` es código legacy **funcional** que implementa la misma interfaz `MotorFacturacion` con smells deliberados: método gigante, primitivos, magic numbers, duplicación y `DateTime.now()` oculto. Pasa el contrato desde el primer día.

`test/proyectos/proyecto_09_rescate_test.dart` ejecuta una única función de contrato contra ambas implementaciones mediante factorías, sin duplicar los casos. El alumno refactoriza el starter sin tocar los tests.

### D6. Proyecto 10 — capstone por capas y fitness test

```text
lib/proyectos/capstone_arquitectura.dart          # barrel
lib/proyectos/capstone_arquitectura/domain/
lib/proyectos/capstone_arquitectura/application/
lib/proyectos/capstone_arquitectura/infrastructure/
```

- Dominio: `SolicitudGasto`, `EstadoSolicitud` sellado, `Categoria`, `Dinero`, reglas de aprobación.
- Aplicación: `ServicioGastos` sobre los puertos `RepositorioGastos`, `Reloj` y `Notificador`.
- Infraestructura: `RepositorioGastosJson` sobre el puerto `Almacen`, `AlmacenEnMemoria`, `AlmacenArchivo`, `RelojSistema`, `NotificadorConsola`.

El fitness test vive en `test/proyectos/proyecto_10_capstone_arquitectura_test.dart`, recorre los archivos de `domain/` y falla si importan `dart:io`, `dart:convert`, `application/` o `infrastructure/`. El `starter/` contiene la aplicación y los adaptadores con TODO; el dominio se entrega resuelto para que el alumno se concentre en las fronteras.

### D7. Sin duplicar los tests de referencia

Los tests nuevos importan `package:dart_poo_lab/proyectos/...` y validan la solución de referencia, igual que 01-06. Los verificadores de starter son scripts independientes con `exitCode`, no tests de la suite, para que un starter sin resolver no rompa `dart test`.

## Risks / Trade-offs

- **09 es el más caro**: exige mantener dos implementaciones y una suite genérica. Mitigación: el contrato se define una vez en `lib/` y ambos lo implementan.
- **El fitness test depende de rutas**: Mitigación: resuelve la ruta desde `Platform.script`/directorio actual y falla con un mensaje claro si no encuentra el dominio.
- **Starter legacy demasiado bueno o demasiado malo**: Mitigación: smells explícitos en comentarios `// SMELL:` y rúbrica centrada en comportamiento preservado.
- **Duplicación de `Dinero` entre proyectos**: Se acepta; cada proyecto es autocontenido y no se importan proyectos entre sí.
