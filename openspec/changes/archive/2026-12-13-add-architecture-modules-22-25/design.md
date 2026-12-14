# Design

## Context

Ver `proposal.md` para la motivación. La restricción que gobierna todo el diseño es **aditiva**: no se modifica ningún archivo existente, y las capacidades nuevas se declaran como specs independientes en lugar de deltas sobre `learning-modules` o `practice-workspace`.

Estado actual relevante:

- La suite `dart test` está en verde (126 tests) y `dart analyze` limpio.
- `dart format` **no** está limpio en 28 archivos existentes; por la restricción aditiva no se corrigen en este cambio.
- Las prácticas 06-21 validan la solución de referencia en `lib/practicas/`, no la entrega del estudiante.
- `.dart_tool/` está versionado y no existe `.gitignore`.

## Goals / Non-Goals

**Goals:**

- Añadir módulos y prácticas 22-25 con la misma convención de nombres y comandos.
- Cerrar el bucle de aprendizaje **solo en el tier nuevo**: entrega propia + verificador ejecutable.
- Mantener `dart analyze` y `dart test` en verde sin tocar archivos existentes.
- Añadir CI que valide el estado del repositorio en cada push/PR.

**Non-Goals:**

- Reescribir prácticas 01-21 ni migrarlas a entrega propia.
- Desversionar `.dart_tool/` (requiere operación de git sobre archivos existentes).
- Editar `README.md`; la ruta nueva se descubre desde `docs/RUTA-EXTENDIDA.md`.
- Añadir dependencias de runtime o de desarrollo distintas de las actuales.

## Decisions

### D1. Capacidades nuevas en lugar de deltas

Se crean `architecture-design-modules` y `architecture-design-practices` como specs nuevas. Alternativa considerada: extender `learning-modules` y `practice-workspace` con deltas. Se descarta porque archivar el cambio reescribiría specs existentes y rompería la restricción de no modificar lo que ya existe.

### D2. Rutas y nombres

```text
modules/22-inyeccion-dependencias-composicion/
modules/23-arquitectura-capas-puertos-adaptadores/
modules/24-errores-como-valores-invariantes/
modules/25-patrones-estructurales-comportamiento/
practicas/22-.../reto.md
practicas/22-.../solucion.dart
practicas/22-.../entrega.dart
practicas/22-.../verificar_entrega.dart
lib/practicas/solucion_22_di_composicion.dart
test/practicas/reto_22_di_composicion_test.dart
```

Se mantiene el prefijo numérico y kebab-case para que `dart analyze`, `dart test` y las globs de CI descubran el tier sin configuración extra.

### D3. Contenido de cada módulo

Cada `README.md` sigue una estructura fija: objetivo, conceptos clave, diagrama Mermaid, "cuándo no usarlo", errores comunes y autoevaluación. El `ejemplo.dart` es autónomo (sin imports del repo) para que `dart run` funcione aislado.

Alcance temático:

| Módulo | Ejemplo | Práctica |
|---|---|---|
| 22 | Servicio con colaboradores inyectados y composition root que intercambia real por fake | Implementar un servicio con dependencias inyectadas y dos cableados |
| 23 | Dominio + caso de uso tras un puerto + adaptador en memoria y de consola | Implementar puerto, caso de uso y adaptador verificable |
| 24 | `Result` sellado + value objects con constructores validantes y switch exhaustivo | Implementar `Result`, smart constructor y caso de uso que devuelve fallos como datos |
| 25 | Builder + decorator + adapter + command/undo sobre un flujo de pedidos | Implementar decorator y especificación componible |

Se eligen pocos patrones por módulo para evitar un catálogo superficial; el objetivo es la decisión y la contrapartida, no la lista.

### D4. Doble verificación en las prácticas nuevas

- **Referencia**: `solucion.dart` importa la API de `lib/practicas/`; `test/practicas/reto_NN_*_test.dart` valida esa API. Es lo que mantiene el verde del repositorio.
- **Entrega**: `entrega.dart` es un stub que compila (`throw UnimplementedError()`), y `verificar_entrega.dart` importa la entrega, comprueba criterios con un helper local y termina con `exitCode = 1` si algo falla.

`verificar_entrega.dart` vive en `practicas/NN/`, fuera de `test/`, así que `dart test` no lo ejecuta y la suite base permanece verde. El estudiante obtiene rojo/verde real de su propio código con `dart run practicas/NN/verificar_entrega.dart`.

Alternativa considerada: poner los tests de entrega en `test/`. Se descarta porque un stub sin resolver rompería `dart test` para todo el repo.

### D5. CI y formato

`.github/workflows/ci.yml` se añade como archivo nuevo con `dart-lang/setup-dart`, `dart pub get`, `dart analyze`, `dart test` y un chequeo de formato **limitado a los archivos nuevos**. El formato global no se exige porque 28 archivos existentes no están formateados y corregirlos violaría la restricción aditiva.

`.gitignore` se añade con entradas para `.dart_tool/`, `build/` y `coverage/`. No se ejecuta `git rm --cached` en este cambio.

### D6. Documentación de la ruta

`docs/RUTA-EXTENDIDA.md` es un archivo nuevo con el índice 22-25, prerrequisitos (módulos 09, 14 y 20 recomendados), comandos y enlace a los proyectos aplicados. No se edita `README.md`.

## Risks / Trade-offs

- **[Duplicación conceptual con los proyectos 01-06]** → Los módulos formalizan decisiones que los proyectos ya usan; el índice explica la relación y remite a los proyectos como práctica integradora.
- **[El stub de entrega rompe `dart analyze` si queda incompleto]** → Todo stub compila con `throw UnimplementedError()`; el criterio se valida en el verificador, no en el análisis estático.
- **[CI de formato solo cubre lo nuevo]** → Aceptado por la restricción aditiva; se documenta como deuda explícita y se puede abordar en un cambio futuro que sí permita tocar archivos existentes.
- **[Cuatro módulos pueden quedarse cortos en profundidad]** → Cada README debe incluir contrapartida y errores comunes; el escenario de profundidad de la spec lo verifica en revisión.
- **[`dart test` verde no valida la entrega del estudiante]** → Es intencional: la entrega se valida con `verificar_entrega.dart` para no acoplar el repo al progreso del estudiante.

## Migration Plan

1. Crear docs y tooling nuevo (`.gitignore`, CI, `docs/RUTA-EXTENDIDA.md`).
2. Añadir módulos 22-25 y verificar `dart run` de cada ejemplo.
3. Añadir APIs en `lib/practicas/`, tests de referencia y prácticas con entrega/verificador.
4. Ejecutar `dart analyze`, `dart test` y los cuatro verificadores; confirmar que no hay diffs en archivos existentes.

Rollback: al ser todo aditivo, revertir el cambio consiste en eliminar los archivos nuevos; ningún archivo previo depende de ellos.
