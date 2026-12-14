# architecture-applied-projects Specification

## Purpose

Definir proyectos aplicados 07-10 que integren arquitectura por capas, inyección de dependencias, errores como valores, patrones de composición y refactoring seguro con contrato verificado.

## Requirements

### Requirement: Estructura del tier aplicado extendido

El sistema SHALL organizar los proyectos 07-10 en `proyectos/` como subdirectorios numerados y en kebab-case, cada uno con `enunciado.md`, `rubrica.md`, `starter/` y `solucion/`, siguiendo la convención de los proyectos existentes.

#### Scenario: Proyectos disponibles

- **WHEN** un estudiante explora `proyectos/`
- **THEN** encuentra cuatro subdirectorios nuevos identificados del 07 al 10 con la misma convención de nombre

#### Scenario: Contenido mínimo

- **WHEN** un estudiante abre un proyecto 07-10
- **THEN** encuentra enunciado, rúbrica, esqueleto de partida y solución de referencia

### Requirement: Enunciado con requisitos y diagramas

Cada proyecto 07-10 SHALL incluir un `enunciado.md` con contexto, requisitos funcionales y no funcionales, reglas de negocio, criterios de aceptación y al menos un diagrama que represente la estructura o el flujo del sistema.

#### Scenario: Diseño guiado

- **WHEN** un estudiante lee el enunciado de un proyecto 07-10
- **THEN** dispone de requisitos, reglas, criterios y un diagrama del sistema

#### Scenario: Decisión de arquitectura

- **WHEN** un estudiante lee el enunciado del proyecto 10
- **THEN** encuentra una sección de ADR que le pide documentar las decisiones de capas y dependencias

### Requirement: Starter con puntos de implementación

Los proyectos 07, 08 y 10 SHALL proveer un `starter/` con la API pública y los puntos de implementación sin resolver, que compile y analice sin errores.

#### Scenario: Punto de partida claro

- **WHEN** un estudiante comienza un proyecto 07, 08 o 10
- **THEN** dispone de un esqueleto con TODOs, la API a implementar y la referencia de qué comportamiento se espera

#### Scenario: Starter analizable

- **WHEN** se ejecuta `dart analyze` sobre el starter sin resolver
- **THEN** el análisis no reporta issues de compilación

### Requirement: Starter legacy funcional y contrato verificado

El proyecto 09 SHALL proveer un `starter/` que ya implementa el comportamiento legacy y una suite de contrato que se ejecute tanto contra el starter como contra la solución de referencia.

#### Scenario: Legacy en verde

- **WHEN** se ejecuta `dart test` antes de refactorizar el starter del proyecto 09
- **THEN** la suite de contrato del proyecto pasa con el código legacy

#### Scenario: Refactor sin cambio de comportamiento

- **WHEN** un estudiante refactoriza el starter del proyecto 09
- **THEN** la misma suite de contrato sigue pasando sin modificar los tests

### Requirement: Solución de referencia y demo

Cada proyecto 07-10 SHALL exponer una API importable en `lib/proyectos/` y una demo ejecutable con `dart run` que demuestre el comportamiento sin aplicación interactiva.

#### Scenario: Demo ejecutable

- **WHEN** un estudiante ejecuta `dart run proyectos/<NN-nombre>/solucion/<archivo>.dart`
- **THEN** el programa corre y muestra una salida que evidencia el comportamiento del sistema

#### Scenario: API importable

- **WHEN** un test importa la API de un proyecto 07-10 desde `package:dart_poo_lab/proyectos/`
- **THEN** la importación resuelve y expone los tipos y servicios del enunciado

### Requirement: Progresión integradora de los proyectos 07-10

El tier extendido SHALL cubrir de forma progresiva inyección de dependencias y adaptadores, errores como valores y especificaciones, refactoring de legacy y un capstone de arquitectura por capas.

#### Scenario: Cobertura temática

- **WHEN** un estudiante completa los proyectos 07-10
- **THEN** ha aplicado sustitución de dependencias, modelado de fallos, composición de reglas, refactoring seguro y separación dominio/aplicación/infraestructura

### Requirement: Verificación del starter sin romper la suite

Los proyectos 07, 08 y 10 SHALL incluir un verificador ejecutable del starter que compruebe la entrega del estudiante sin modificar el resultado de `dart test`.

#### Scenario: Starter sin resolver

- **WHEN** un estudiante ejecuta el verificador del starter sin implementar los TODOs
- **THEN** el verificador falla e indica los criterios pendientes sin afectar a la suite base

#### Scenario: Starter resuelto

- **WHEN** un estudiante implementa el starter y ejecuta el verificador
- **THEN** el verificador termina con éxito sin necesidad de ejecutar los tests de referencia

### Requirement: Fitness test de arquitectura

El proyecto 10 SHALL incluir una verificación automatizada de que el dominio no depende de infraestructura ni de APIs de entrada/salida.

#### Scenario: Dominio aislado

- **WHEN** se inspecciona el código de dominio del capstone de arquitectura
- **THEN** no contiene imports de infraestructura, `dart:io` ni `dart:convert`

### Requirement: Compatibilidad con los proyectos existentes

La incorporación de los proyectos 07-10 SHALL dejar intactos los proyectos 01-06, sus APIs, tests y documentación.

#### Scenario: Proyectos previos sin cambios

- **WHEN** se revisa el historial del cambio
- **THEN** ningún archivo de `proyectos/01-*` a `proyectos/06-*`, `lib/proyectos/` existente, `test/proyectos/` existente ni `README.md` aparece modificado o eliminado

#### Scenario: Suite base en verde

- **WHEN** se ejecuta `dart analyze` y `dart test` tras agregar el tier
- **THEN** el análisis no reporta issues y los tests existentes siguen pasando

### Requirement: Sin dependencias de runtime

Los proyectos 07-10 SHALL implementarse solo con la SDK de Dart y, como máximo, `package:test` como dependencia de desarrollo.

#### Scenario: Dependencias del proyecto

- **WHEN** se inspecciona `pubspec.yaml`
- **THEN** no hay dependencias de runtime nuevas y las dependencias de desarrollo siguen siendo las existentes
