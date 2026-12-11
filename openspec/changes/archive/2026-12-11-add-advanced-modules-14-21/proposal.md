# Proposal

## Why

El laboratorio cubre POO clásica y Dart moderno de nivel intermedio (módulos 01-13), pero cada tema se queda en una introducción: los ejemplos rondan las 25-70 líneas y no se profundiza en los mecanismos que aparecen en código real (igualdad e inmutabilidad, operadores, genéricos avanzados, streams avanzados, concurrencia, serialización, testing y seguridad de tipos). Sin una ruta de continuación, el estudiante consolida lo básico pero no desarrolla criterio para diseñar y verificar código Dart maduro. Ampliar el currículo con un tier avanzado verificable cierra esa brecha.

## What Changes

- Agregar 8 módulos avanzados (14-21) en `modules/`, cada uno con `README.md` (objetivo + conceptos + diagrama Mermaid) y `ejemplo.dart` ejecutable, cubriendo:
  - **14** igualdad, inmutabilidad y value objects (`==`/`hashCode`/`identical`, `Object.hash`, `copyWith`, `Comparable`, objetos como claves).
  - **15** sobrecarga de operadores y clases `callable` (`+ - * == < []`, `call()`, coherencia con igualdad).
  - **16** genéricos avanzados (bounds, métodos/typedefs genéricos, covarianza, `covariant`, factories genéricas).
  - **17** streams avanzados (`StreamController` single/broadcast, `StreamSubscription`, `transform`/`expand`, errores, `Completer`, `Future.wait/any/timeout`).
  - **18** isolates y concurrencia (`Isolate.run`, `Isolate.spawn`, `SendPort`/`ReceivePort`, paso de mensajes, sin memoria compartida).
  - **19** serialización JSON (`dart:convert`, `fromJson`/`toJson` manual, anidados/listas, JSON polimórfico con `sealed`, validación).
  - **20** testing y dobles de prueba (`group`/`setUp`/`tearDown`, matchers, `throwsA`, async, fakes/stubs/spies manuales, TDD).
  - **21** extension types y seguridad de tipos (extension types, `implements`, newtype `UserId`/`Email`, validación, límites estáticos).
- Agregar prácticas 14-21 en `practicas/` con `reto.md` y `solucion.dart` de referencia completa y ejecutable, alineadas a cada módulo.
- Incorporar verificación automatizada de las prácticas 14-21 mediante `dart test` con código importable en `lib/practicas/`, sin añadir dependencias nuevas (JSON manual y dobles de prueba manuales).
- Elevar el límite inferior de SDK en `pubspec.yaml` de `^3.0.0` a `^3.3.0` para habilitar `extension types` (módulo 21). No hay consumidores externos (`publish_to: none`).
- Actualizar `README.md` con la ruta 14-21, la estructura nueva y los comandos de verificación.
- No se modifica el contenido de los módulos/prácticas 01-13 (se mantienen compatibles y pasando sus tests).

## Capabilities

### New Capabilities

<!-- Ninguna. Se extienden capacidades existentes. -->

### Modified Capabilities

- `learning-modules`: agregar la cobertura avanzada 14-21 como requisito de la ruta de aprendizaje, manteniendo la convención de módulo (README con diagrama + ejemplo ejecutable).
- `practice-workspace`: agregar prácticas avanzadas 14-21 con solución de referencia y verificación automatizada opcional, manteniendo el uso sin aplicación interactiva.

## Impact

- Contenido: `modules/14-*` a `modules/21-*`, `practicas/14-*` a `practicas/21-*`.
- Código importable para tests: `lib/practicas/solucion_14_*.dart` a `solucion_21_*.dart`.
- Verificación: `test/practicas/reto_14_*_test.dart` a `reto_21_*_test.dart`.
- Tooling: `pubspec.yaml` (solo cambia el límite inferior de SDK; sin nuevas dependencias), `pubspec.lock` actualizado por resolución al implementar.
- Documentación: `README.md`.
- Sin cambios de API de runtime ni aplicación interactiva; sin breaking changes para consumidores (no hay publicación).
