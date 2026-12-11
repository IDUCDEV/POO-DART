# Proposal

## Why

El laboratorio ya cubre POO clásica, Dart moderno intermedio (01-13) y un tier avanzado de lenguaje (14-21). Cada tema se practica de forma aislada, con ejemplos y retos acotados a un concepto. Falta el paso que consolida todo: resolver problemas completos donde haya que modelar un dominio, diseñar y orquestar clases, elegir patrones, diagramar un sistema y verificar el comportamiento. Sin ese tier aplicado, el estudiante conoce las piezas pero no desarrolla criterio para combinarlas en un diseño coherente. Este cambio agrega un conjunto progresivo de proyectos integradores para internalizar el aprendizaje mediante la práctica.

## What Changes

- Agregar un tier aplicado de 6 proyectos en `proyectos/NN-nombre/`, progresivos y de dificultad creciente:
  - **01 sistema-biblioteca**: dominio, value objects, estados `sealed`, repositorios en memoria, política de multas y persistencia JSON.
  - **02 checkout-ecommerce**: carrito, `Dinero` con operadores, descuentos por estrategia, eventos `sealed` con JSON y checkout reactivo con `Stream`.
  - **03 kanban-reactivo**: tablero, command pattern con undo/redo, `StreamController` broadcast, observer y persistencia JSON.
  - **04 motor-reservas**: rangos de fechas, solapamientos, política de precios, idempotencia y cancelaciones.
  - **05 procesador-pedidos**: cola con backpressure, cálculo CPU-bound en isolates y agregación de reportes.
  - **06 capstone-guiado**: diseño desde cero (casos de uso, diagramas, mini-ADR, implementación por capas y tests) con dominios a elegir.
- Cada proyecto incluye `enunciado.md` (contexto, requisitos, reglas de negocio, criterios de aceptación y diagramas Mermaid provistos), `rubrica.md` (checklist de evaluación), `starter/` (esqueleto con la API pública y `UnimplementedError`), `solucion/` (demo ejecutable) y una API de referencia en `lib/proyectos/` con tests de aceptación en `test/proyectos/`.
- Actualizar `README.md` con la estructura del tier aplicado, el orden recomendado y los comandos de trabajo/verificación.
- No se modifica el contenido de módulos, prácticas ni APIs de 01-21; el tier aplicado los consume.
- Sin dependencias nuevas: JSON con `dart:convert`, dobles de prueba manuales y concurrencia con `dart:isolate`.

## Capabilities

### New Capabilities

- `applied-projects`: proyectos integradores que combinan los conceptos de los módulos 01-21 para diseñar, orquestar y verificar sistemas completos.

### Modified Capabilities

<!-- Ninguna. Se agrega una capability nueva y no se alteran las existentes. -->

## Impact

- Contenido nuevo: `proyectos/01-sistema-biblioteca/` a `proyectos/06-capstone-guiado/`.
- Código importable: `lib/proyectos/<nombre>.dart`.
- Verificación: `test/proyectos/NN_<nombre>_test.dart`.
- Documentación: `README.md`.
- Tooling: sin cambios en `pubspec.yaml` (se mantiene `sdk: ^3.3.0`, solo `lints`/`test` como dev). Sin dependencias de runtime.
- No hay breaking changes ni modificaciones a 01-21.
