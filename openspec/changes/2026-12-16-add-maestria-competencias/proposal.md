# Proposal

## Why

El repositorio ya cubre 25 módulos, 25 prácticas y 10 proyectos con verificación automática, pero el estudiante no puede responder "¿qué dominio de verdad?": no existe una definición observable de nivel ni un modo de medirla. Sin esa meta, la ruta se vuelve una secuencia de contenidos vistos en lugar de una práctica deliberada.

## What Changes

- Publicar una matriz de competencias con niveles observables (N1 a N5) para los conceptos de los módulos 01-25 y los proyectos 01-10, donde cada nivel quede demostrado por un artefacto verificable ya existente o por uno nuevo del tier de maestría.
- Añadir un manifiesto de evidencia que asocie cada nivel con un verificador ejecutable y el criterio que comprueba.
- Añadir el comando `dart run maestria/progreso.dart`, que ejecuta esos verificadores y reporta el nivel alcanzado por competencia sin revelar soluciones de referencia.
- Documentar el acceso al tier en un archivo nuevo `docs/MAESTRIA.md`, sin editar el `README.md` existente.
- Mantener intactos módulos, prácticas, proyectos, `lib/`, `test/`, `pubspec.yaml` y la suite base.

## Capabilities

### New Capabilities

- `maestria-competencias`: define la matriz de niveles observables por concepto, la evidencia que los demuestra y el informe de progreso usuario a usuario.

### Modified Capabilities

- Ninguna. Los requisitos de `learning-modules`, `practice-workspace`, `applied-projects` y el tier de arquitectura no cambian: este cambio solo agrega una capa de medición sobre ellos.

## Impact

- Archivos nuevos: `maestria/COMPETENCIAS.md`, `maestria/evidencia.json`, `maestria/progreso.dart`, `docs/MAESTRIA.md`.
- Sin dependencias nuevas: el CLI usa solo `dart:io` y `dart:convert` de la SDK; `pubspec.yaml` no se modifica.
- Sin cambios en la suite `dart test` ni en el workflow de CI existente.
- El verificador es de solo lectura sobre el resto del repositorio: ejecuta otros verificadores y lee archivos, nunca los edita.
