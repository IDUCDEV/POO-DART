# Proposal

## Why

En los proyectos 01-10 el estudiante recibe una API y criterios de aceptación cerrados. Eso entrena la implementación, pero no la decisión: en un proyecto real el requisito llega incompleto y alguien tiene que preguntar, elegir un diseño y defenderlo sin romper lo que ya funciona.

## What Changes

- Añadir tres ejercicios de cambio de requisitos anclados a los proyectos 01, 08 y 10: moneda y redondeo para la biblioteca, cobertura y reglas de tarifas para el motor de envío, y auditoría de aprobaciones para el capstone de arquitectura.
- Publicar cada ejercicio con un `contexto.md` de solo lectura, un `change-request.md` deliberadamente incompleto, un `preguntas.md` para las preguntas a Producto antes de programar y un `respuestas.md` cerrado hasta después de escribir esas preguntas.
- Exigir un `decisiones.md` con al menos una decisión de diseño, la alternativa descartada y sus consecuencias, en formato ADR breve.
- Dar un `entrega.dart` editable y un verificador que ejecuta el contrato del proyecto original junto con comprobaciones del requisito nuevo, sin modificar los tests existentes.
- Registrar los ejercicios en `maestria/evidencia.json` y `maestria/COMPETENCIAS.md` como evidencia de los niveles de decisión, y documentarlos en `docs/MAESTRIA.md`.
- Mantener intactos los proyectos 01-10, sus APIs, tests, módulos, prácticas, `lib/`, `test/`, `pubspec.yaml` y la suite base.

## Capabilities

### New Capabilities

- `maestria-ambiguedad`: define la práctica de recibir requisitos incompletos, formular preguntas, documentar decisiones de arquitectura y evolucionar un proyecto sin romper su contrato anterior.

### Modified Capabilities

- Ninguna. Los requisitos de `applied-projects`, `architecture-applied-projects` y `maestria-competencias` no cambian: los ejercicios nuevos viven fuera de los proyectos existentes.

## Impact

- Directorio nuevo: `maestria/ambiguedad/` con tres subdirectorios numerados y en kebab-case.
- Archivos existentes del tier de maestría que se amplían: `maestria/evidencia.json`, `maestria/COMPETENCIAS.md` y `docs/MAESTRIA.md`.
- El verificador ejecuta los tests de aceptación existentes como proceso hijo, en modo solo lectura, y añade comprobaciones propias sobre `entrega.dart`.
- Sin dependencias nuevas y sin cambios en `dart test`, `dart analyze` ni en el workflow de CI.
