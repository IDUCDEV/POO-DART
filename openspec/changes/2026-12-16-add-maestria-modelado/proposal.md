# Proposal

## Why

El repositorio está lleno de diagramas Mermaid, pero siempre como material entregado: el estudiante los estudia y nunca los produce ni comprueba que sean coherentes con los requisitos y con el código. En un contexto donde la IA genera implementaciones a partir de una descripción, traducir requisitos a un modelo es la decisión que determina qué se va a generar.

## What Changes

- Crear `maestria/modelado/` con una guía breve de cuándo usar `classDiagram`, `sequenceDiagram`, `stateDiagram` y `flowchart`, usando como ejemplos los diagramas ya presentes en `modules/` y `proyectos/`.
- Publicar ejercicios donde el estudiante recibe `requisitos.md` y produce `diagrama.md` en Mermaid, junto con `trazabilidad.md` que enlace cada requisito con elementos del modelo, clases del API y tests.
- Declarar en `elementos.json` las clases, relaciones, mensajes y estados esperados por ejercicio, y verificar el diagrama del estudiante mediante comprobaciones sobre el texto Mermaid y cotejo con los símbolos del API Dart, sin añadir dependencias.
- Añadir tres pistas escalonadas por ejercicio y una implementación de referencia aislada en `maestria/_referencia/modelado/`, con un verificador ciego.
- Registrar los ejercicios en `maestria/evidencia.json` y `maestria/COMPETENCIAS.md` como evidencia de modelado y decisión, y documentarlos en `docs/MAESTRIA.md`.
- Mantener intactos los diagramas provistos en módulos y proyectos, sus APIs, tests, `lib/`, `test/`, el `pubspec.yaml` raíz y la suite base.

## Capabilities

### New Capabilities

- `maestria-modelado`: define la práctica de elegir, producir y verificar diagramas que traducen requisitos en un modelo coherente con el código y con la arquitectura declarada.

### Modified Capabilities

- Ninguna. `learning-modules`, `applied-projects`, `architecture-design-modules` y `architecture-applied-projects` conservan sus requisitos: los diagramas que ya exigen siguen siendo provistos y no cambian.

## Impact

- Directorios nuevos: `maestria/modelado/` con `guia/`, `ejercicios/`, `pistas/` y `maestria/_referencia/modelado/`.
- Archivos existentes del tier de maestría que se amplían: `maestria/evidencia.json`, `maestria/COMPETENCIAS.md` y `docs/MAESTRIA.md`.
- Mermaid sigue siendo texto versionable en Markdown, coherente con la decisión registrada en el cambio `2026-12-06-dart-poo-lab`.
- Sin dependencias nuevas y sin cambios en `dart analyze`, `dart test` ni en el workflow de CI.
