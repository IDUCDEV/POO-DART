# Spec Delta

## ADDED Requirements

### Requirement: Prácticas avanzadas por módulo
El espacio de prácticas SHALL incluir subdirectorios 14 a 21 vinculados a los módulos avanzados, cada uno con un `reto.md` y una `solucion.dart` de referencia alineados al tema del módulo.

#### Scenario: Práctica avanzada disponible
- **WHEN** un estudiante explora `practicas/`
- **THEN** encuentra un subdirectorio por cada módulo avanzado (14 a 21) identificable por la misma convención de nombre

#### Scenario: Enunciado y solución de referencia
- **WHEN** un estudiante abre la práctica de un módulo avanzado
- **THEN** dispone de un enunciado con consigna y criterios de aceptación, y de una solución de referencia completa

### Requirement: Solución de referencia ejecutable
La solución de cada práctica avanzada SHALL ejecutarse con `dart run` y demostrar el comportamiento pedido en el reto sin requerir una aplicación interactiva.

#### Scenario: Ejecución de la solución
- **WHEN** un estudiante ejecuta `dart run practicas/<NN-tema>/solucion.dart`
- **THEN** el programa corre localmente y muestra una salida que evidencia el comportamiento solicitado

### Requirement: Verificación automatizada de referencia
Las prácticas avanzadas SHALL incluir tests ejecutables con `dart test` que validen el comportamiento de la solución de referencia; estos tests son una verificación adicional y opcional, y la práctica SHALL seguir siendo resoluble y ejecutable sin ellos.

#### Scenario: Suite de referencia en verde
- **WHEN** se ejecuta `dart test` en la raíz del repositorio
- **THEN** los tests de los retos 14 a 21 pasan junto con los tests existentes

#### Scenario: Independencia de la verificación
- **WHEN** un estudiante decide no ejecutar los tests
- **THEN** puede leer el enunciado, editar su propio código y ejecutar la solución con `dart run` sin depender de la validación automática

### Requirement: Sin dependencias de runtime para las prácticas
Las prácticas avanzadas SHALL implementarse solo con la SDK de Dart y, como máximo, `package:test` como dependencia de desarrollo, sin incorporar dependencias de runtime nuevas.

#### Scenario: Dependencias del proyecto
- **WHEN** se inspecciona `pubspec.yaml`
- **THEN** no hay dependencias de runtime nuevas y las únicas dependencias de desarrollo siguen siendo las existentes (lint y test)

#### Scenario: Resolución de dependencias
- **WHEN** se ejecuta `dart pub get` tras el cambio
- **THEN** la resolución termina sin incorporar paquetes de runtime adicionales
