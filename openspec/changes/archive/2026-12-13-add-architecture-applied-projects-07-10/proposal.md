# Proposal

## Why

Los proyectos aplicados 01-06 integran dominio, patrones clásicos, streams, concurrencia y JSON, pero no aplican las decisiones de los módulos 22-25: inyección de dependencias, límites entre capas, errores como valores y refactoring seguro. Falta un tier aplicado que convierta esas ideas en práctica integradora.

## What Changes

- Agregar 4 proyectos aplicados nuevos (07-10) en `proyectos/`, cada uno con `enunciado.md` (contexto, requisitos, reglas, criterios y diagramas), `rubrica.md`, `starter/`, `solucion/`, API en `lib/proyectos/`, tests en `test/proyectos/` y demo ejecutable:
  - `07-servicio-suscripciones`: puertos, adaptadores, composition root e inyección por constructor.
  - `08-motor-tarifas-envio`: `Result`, invariantes, especificaciones combinables y decoradores.
  - `09-rescate-codigo-legacy`: refactorizar un starter funcional con smells manteniendo el contrato verificado.
  - `10-capstone-arquitectura`: dominio, aplicación e infraestructura separados, DI, errores como valores, persistencia JSON, ADR y fitness test de imports.
- Incluir un `verificar_starter.dart` en los proyectos 07, 08 y 10 para que el estudiante valide su propio esqueleto sin romper la suite base.
- En el proyecto 09, hacer que el `starter/` sea código legacy funcional y que una suite de contrato se ejecute tanto contra el starter como contra la solución de referencia.
- Agregar `docs/PROYECTOS-EXTENDIDOS.md` como índice del tier (sin editar `README.md` ni `docs/RUTA-EXTENDIDA.md`).
- Restricción de alcance: no se modifica ningún archivo de `proyectos/01-06`, `lib/`, `test/`, specs actuales, `README.md` ni el cambio `add-architecture-modules-22-25`.

## Capabilities

### New Capabilities

- `architecture-applied-projects`: proyectos aplicados 07-10 que integran arquitectura, errores como valores, patrones y refactoring con contrato verificado.

### Modified Capabilities

<!-- Ninguna: el cambio es aditivo y no altera requisitos existentes. -->

## Impact

- Contenido nuevo: `proyectos/07-*` a `proyectos/10-*`.
- Código importable nuevo: `lib/proyectos/` (suscripciones, tarifas, rescate legacy y capstone por capas).
- Verificación nueva: `test/proyectos/proyecto_07_*` a `proyecto_10_*` y verificadores de starter.
- Documentación: `docs/PROYECTOS-EXTENDIDOS.md`.
- Sin dependencias nuevas ni breaking changes: la ruta 01-06 permanece intacta.
