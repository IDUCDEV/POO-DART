# applied-projects Specification

## Purpose

Definir un tier de proyectos aplicados que integren, de forma progresiva y verificable, los conceptos de los módulos 01-21 mediante enunciados, esqueletos, soluciones de referencia y tests.

## Requirements

### Requirement: Estructura de proyecto aplicado

El sistema SHALL organizar el tier aplicado en `proyectos/` con subdirectorios numerados y en kebab-case (`NN-nombre`), cada uno con `enunciado.md`, `rubrica.md`, un directorio `starter/` y un directorio `solucion/`, de forma consistente con la convención del repositorio.

#### Scenario: Proyecto aplicado disponible

- **WHEN** un estudiante explora el directorio `proyectos/`
- **THEN** encuentra subdirectorios numerados por proyecto, identificables por la misma convención de nombre usada en el resto del repositorio

#### Scenario: Contenido mínimo por proyecto

- **WHEN** un estudiante abre un proyecto aplicado
- **THEN** encuentra un enunciado, una rúbrica, un esqueleto de partida y una solución de referencia

### Requirement: Enunciado con requisitos y diagramas

Cada proyecto SHALL incluir un `enunciado.md` con el contexto del problema, los requisitos funcionales y no funcionales, las reglas de negocio, los criterios de aceptación y diagramas (por ejemplo Mermaid) que representen el diseño del sistema.

#### Scenario: Diseño guiado

- **WHEN** un estudiante lee el enunciado de un proyecto
- **THEN** dispone de requisitos, criterios de aceptación y al menos un diagrama que describe la estructura o el flujo del sistema

### Requirement: Esqueleto de partida y contrato de tests

Cada proyecto SHALL proveer un `starter/` con la API pública y los puntos de implementación sin resolver, y la solución de referencia SHALL estar cubierta por tests de aceptación ejecutables, de modo que el estudiante pueda implementar el esqueleto guiándose por el contrato verificado.

#### Scenario: Punto de partida claro

- **WHEN** un estudiante comienza un proyecto
- **THEN** dispone de un esqueleto con la API a implementar y de tests que definen el comportamiento esperado

#### Scenario: Contrato verificado

- **WHEN** se ejecuta `dart test` en la raíz del repositorio
- **THEN** los tests de aceptación de los proyectos aplicados pasan junto con la suite existente

### Requirement: Solución de referencia ejecutable

La solución de referencia de cada proyecto SHALL exponer una API importable en `lib/proyectos/` y una demo ejecutable con `dart run` que demuestre el comportamiento del sistema sin requerir una aplicación interactiva.

#### Scenario: Ejecución de la demo

- **WHEN** un estudiante ejecuta `dart run proyectos/<NN-nombre>/solucion/<archivo>.dart`
- **THEN** el programa corre localmente y muestra una salida que evidencia el comportamiento del sistema

### Requirement: Progresión integradora de seis proyectos

El tier aplicado SHALL incluir seis proyectos progresivos que integren de forma creciente los conceptos de los módulos 01-21: dominio y value objects, patrones de diseño, streams, concurrencia, serialización, testing y seguridad de tipos.

#### Scenario: Cobertura integradora

- **WHEN** un estudiante completa los seis proyectos
- **THEN** ha aplicado modelado de dominio, diseño de clases y patrones, flujos asincrónicos, concurrencia, serialización y verificación con tests

### Requirement: Sin dependencias de runtime para proyectos

Los proyectos aplicados SHALL implementarse solo con la SDK de Dart y, como máximo, `package:test` como dependencia de desarrollo, sin incorporar dependencias de runtime nuevas.

#### Scenario: Dependencias del proyecto

- **WHEN** se inspecciona `pubspec.yaml`
- **THEN** no hay dependencias de runtime nuevas y las únicas dependencias de desarrollo siguen siendo las existentes (lint y test)
