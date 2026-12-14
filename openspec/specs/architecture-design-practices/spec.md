# architecture-design-practices Specification

## Purpose

Definir el espacio de práctica del tier de arquitectura 22-25, con enunciados, soluciones de referencia verificables y un espacio de entrega propio del estudiante que no altera la suite base.

## Requirements

### Requirement: Estructura de las prácticas 22-25

El sistema SHALL organizar las prácticas del tier en `practicas/` como subdirectorios 22 a 25 con el mismo nombre que su módulo, cada uno con `reto.md`, `solucion.dart` de referencia y un archivo de entrega del estudiante.

#### Scenario: Práctica disponible

- **WHEN** un estudiante explora `practicas/`
- **THEN** encuentra un subdirectorio 22 a 25 por cada módulo del tier, con la misma convención de nombre

#### Scenario: Contenido mínimo por práctica

- **WHEN** un estudiante abre una práctica 22-25
- **THEN** encuentra un enunciado, una solución de referencia ejecutable y un archivo de entrega propio

### Requirement: Enunciado con consigna y criterios

Cada `reto.md` SHALL describir la consigna, vincularla con el módulo correspondiente e incluir criterios de aceptación verificables.

#### Scenario: Consigna clara

- **WHEN** un estudiante lee el `reto.md` de una práctica 22-25
- **THEN** identifica qué construir, qué concepto del módulo aplica y cómo se comprobará su solución

#### Scenario: Criterios verificables

- **WHEN** un estudiante revisa los criterios de aceptación
- **THEN** cada criterio describe un comportamiento observable que puede comprobarse con un test o un comando

### Requirement: Solución de referencia ejecutable

Cada práctica 22-25 SHALL incluir una solución de referencia que se ejecute con `dart run` y demuestre el comportamiento pedido.

#### Scenario: Ejecución de la referencia

- **WHEN** un estudiante ejecuta `dart run practicas/<NN-tema>/solucion.dart`
- **THEN** el programa corre localmente y muestra una salida que evidencia el comportamiento solicitado

### Requirement: API importable y tests de referencia

Cada práctica SHALL exponer su API en `lib/practicas/` y estar cubierta por tests en `test/practicas/` que validen la solución de referencia.

#### Scenario: Suite de referencia en verde

- **WHEN** se ejecuta `dart test` en la raíz del repositorio
- **THEN** los tests de las prácticas 22-25 pasan junto con la suite existente

#### Scenario: API importable

- **WHEN** un test importa la API de una práctica 22-25 desde `package:dart_poo_lab/practicas/`
- **THEN** la importación resuelve y expone las clases y funciones del enunciado

### Requirement: Entrega del estudiante verificable

Cada práctica SHALL incluir un archivo de entrega editable y un verificador ejecutable que compruebe esa entrega sin depender de los tests de referencia.

#### Scenario: Verificación de la entrega

- **WHEN** un estudiante implementa su entrega y ejecuta el verificador de la práctica
- **THEN** el verificador reporta qué criterios se cumplen y cuáles fallan, sin modificar la suite base

#### Scenario: Entrega incompleta

- **WHEN** un estudiante ejecuta el verificador con una entrega sin resolver
- **THEN** el verificador falla de forma clara e indica el criterio pendiente, sin afectar a `dart test`

### Requirement: Independencia de la verificación automática

Las prácticas 22-25 SHALL poder resolverse y ejecutarse sin ejecutar los tests ni el verificador, manteniendo la naturaleza de repositorio de estudio sin aplicación interactiva.

#### Scenario: Uso sin verificación

- **WHEN** un estudiante decide no ejecutar los tests ni el verificador
- **THEN** puede leer el enunciado, editar su entrega y ejecutar la solución de referencia con `dart run`

### Requirement: Sin dependencias de runtime para las prácticas

Las prácticas 22-25 SHALL implementarse solo con la SDK de Dart y, como máximo, `package:test` como dependencia de desarrollo.

#### Scenario: Dependencias del proyecto

- **WHEN** se inspecciona `pubspec.yaml`
- **THEN** no hay dependencias de runtime nuevas y las dependencias de desarrollo siguen siendo las existentes
