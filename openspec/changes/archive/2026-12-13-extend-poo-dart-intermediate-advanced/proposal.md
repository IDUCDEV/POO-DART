# Proposal

## Why

El repositorio cubre los fundamentos de POO en Dart (módulos 01-05), pero no ofrece una ruta de continuación para consolidar POO y Dart a nivel medio-avanzado, ni mecanismos automáticos para verificar las soluciones de las prácticas. Ampliar el currículo y añadir verificación/tooling permite estudiar conceptos más profundos con retroalimentación inmediata y consistente.

## What Changes

- Agregar 8 módulos nuevos de aprendizaje (06-13) en `modules/`, cada uno con `README.md` (explicación + diagrama) y `ejemplo.dart` ejecutable, cubriendo:
  - POO: mixins, clases abstractas avanzadas/sealed (Dart 3), generics, composición vs herencia, polimorfismo avanzado, interfaces implícitas, enums con comportamiento, patrones (factory/strategy/observer), principios SOLID.
  - Dart: null safety en profundidad, collections/iterables, extensions, records, pattern matching, async/await/Streams/Futures, manejo de errores/excepciones.
- Agregar prácticas 06-13 en `practicas/` con `reto.md` y `solucion.dart` de referencia completa (no plantilla TODO) alineadas a cada módulo.
- Incorporar verificación automatizada de prácticas nuevas mediante `dart test` y estructura `lib/` + `test/` (código importable por tests; ejemplos siguen ejecutándose con `dart run`).
- Agregar `analysis_options.yaml` con lints recomendados y actualizar `pubspec.yaml` (dev_dependencies para lint/test).
- Actualizar `README.md` con la nueva ruta de módulos y comandos de análisis/pruebas.
- No se modifica el contenido de los módulos/prácticas 01-05 existentes (solo se mantienen compatibles).

## Capabilities

### New Capabilities

<!-- Ninguna. Se extienden capacidades existentes. -->

### Modified Capabilities
- `learning-modules`: ampliar la cobertura más allá de los fundamentos iniciales con módulos medio-avanzados de POO/Dart moderno, manteniendo la convención y estructura de módulo.
- `practice-workspace`: incorporar prácticas verificables automáticamente para los nuevos retos (tests), manteniendo la ejecución directa sin aplicación interactiva.

## Impact

- Contenido: `modules/06-*` a `modules/13-*`, `practicas/06-*` a `practicas/13-*`.
- Código importable para tests: `lib/` (estructura y exports a definir en design).
- Verificación/calidad: `test/`, `analysis_options.yaml`, `pubspec.yaml`, `pubspec.lock` (actualizado por resolución de dependencias al implementar).
- Documentación: `README.md`.
- Sin cambios de API de runtime ni aplicación interactiva; sin breaking changes.
