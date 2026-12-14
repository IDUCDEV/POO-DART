# Proposal

## Why

La ruta actual cubre POO y Dart moderno (01-21) y proyectos aplicados, pero no enseña diseño de arquitectura: inyección de dependencias, límites entre capas, modelado de errores como valores ni patrones más allá de factory/strategy/observer. Son justo las decisiones que la IA no resuelve bien por ti y las que más pesan al mantener código generado.

## What Changes

- Agregar 4 módulos nuevos (22-25) en `modules/`, cada uno con `README.md` (conceptos, diagrama, cuándo no usarlo, errores comunes y autoevaluación) y `ejemplo.dart` ejecutable:
  - `22-inyeccion-dependencias-composicion`: inyección por constructor, composition root y colaboradores sustituibles.
  - `23-arquitectura-capas-puertos-adaptadores`: dominio/aplicación/infraestructura, inversión de dependencias y límites.
  - `24-errores-como-valores-invariantes`: `Result` sellado, smart constructors, "parse, don't validate" y estados ilegales imposibles.
  - `25-patrones-estructurales-comportamiento`: builder, decorator, adapter, command/state, visitor, specification y cuándo no aplicar un patrón.
- Agregar 4 prácticas nuevas (22-25) con `reto.md`, `solucion.dart` de referencia, API importable en `lib/practicas/` y tests en `test/practicas/`, siguiendo la convención existente.
- Incluir en cada práctica un espacio de entrega propio y un verificador ejecutable opcional, para que el estudiante valide su código sin depender de los tests de referencia ni alterar la suite base.
- Agregar `docs/RUTA-EXTENDIDA.md` como índice del tier (sin editar el `README.md` existente).
- Agregar `.gitignore` y un workflow de CI que ejecute `dart format --output=none --set-exit-if-changed`, `dart analyze` y `dart test`.
- Restricción de alcance: ningún archivo existente de `modules/01-21`, `practicas/01-21`, `lib/`, `test/`, `pubspec.yaml`, `analysis_options.yaml`, specs actuales ni `README.md` se modifica o elimina.

## Capabilities

### New Capabilities

- `architecture-design-modules`: estructura, contenido mínimo y cobertura de los módulos 22-25 sobre diseño de arquitectura, errores e invariantes y patrones.
- `architecture-design-practices`: espacio de práctica y verificación para los módulos 22-25, con solución de referencia, tests y entrega propia del estudiante.

### Modified Capabilities

<!-- Ninguna: el cambio es aditivo y no altera requisitos de capacidades existentes. -->

## Impact

- Contenido nuevo: `modules/22-*` a `modules/25-*` y `practicas/22-*` a `practicas/25-*`.
- Código importable nuevo: `lib/practicas/solucion_22_*.dart` a `solucion_25_*.dart`.
- Verificación nueva: `test/practicas/reto_22_*_test.dart` a `reto_25_*_test.dart` y verificadores de entrega.
- Documentación: `docs/RUTA-EXTENDIDA.md`.
- Tooling: `.gitignore` y `.github/workflows/ci.yml` (sin cambios en dependencias de runtime).
- Sin breaking changes: toda la ruta 01-21 permanece intacta y verificable.
