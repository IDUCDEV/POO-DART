# practice-workspace Specification

## Purpose

Definir un espacio de prácticas por módulo donde el estudiante pueda resolver retos de POO en Dart y guardar sus propias soluciones.

## Requirements

### Requirement: Estructura del espacio de prácticas
El sistema SHALL organizar las prácticas dentro de `practicas/` en subdirectorios vinculados a los módulos de aprendizaje, siguiendo una convención de nombre consistente con la de los módulos.

#### Scenario: Prácticas organizadas por módulo
- **WHEN** un estudiante explora el directorio `practicas/`
- **THEN** encuentra subdirectorios correspondientes a los módulos, identificables por la misma convención de nombre

### Requirement: Enunciado de práctica por módulo
Cada espacio de práctica de un módulo SHALL incluir un enunciado que describa el reto a resolver relacionado con el concepto del módulo.

#### Scenario: Reto disponible
- **WHEN** un estudiante abre la práctica de un módulo
- **THEN** dispone de un enunciado que indica qué debe construir o resolver usando el concepto del módulo

### Requirement: Espacio para solución del estudiante
Cada espacio de práctica SHALL permitir que el estudiante registre su solución como código Dart dentro del directorio de esa práctica.

#### Scenario: Registro de solución
- **WHEN** un estudiante resuelve un reto
- **THEN** puede guardar su solución como archivo `.dart` dentro del directorio de la práctica correspondiente

### Requirement: Independencia respecto a la app interactiva
El espacio de prácticas SHALL funcionar como archivos del repositorio (enunciados y código) sin depender de una aplicación/CLI interactiva ni de validación automática.

#### Scenario: Uso sin aplicación interactiva
- **WHEN** un estudiante quiere realizar una práctica
- **THEN** puede leer el enunciado y editar/ejecutar su código Dart directamente sin iniciar una aplicación interactiva del proyecto

### Requirement: Prácticas medio-avanzadas alineadas a módulos
Cada módulo nuevo 06-13 SHALL tener una práctica correspondiente en `practicas/` con un enunciado (`reto.md`) y una solución de referencia en Dart (`solucion.dart`) que implemente el reto usando el concepto del módulo.

#### Scenario: Práctica disponible para módulo nuevo
- **WHEN** un estudiante abre la práctica de un módulo 06-13
- **THEN** encuentra el enunciado del reto y una solución de referencia ejecutable con `dart run`

### Requirement: Verificación automatizada de prácticas nuevas
El proyecto SHALL incluir una estructura de verificación automatizada (`lib/` y `test/`) y configuración para ejecutar `dart test` que valide el comportamiento esperado de las prácticas nuevas (06-13). Las prácticas 01-05 existentes no requieren modificación.

#### Scenario: Ejecución de pruebas del proyecto
- **WHEN** un estudiante ejecuta `dart test` en la raíz del repositorio
- **THEN** las pruebas de las prácticas 06-13 se ejecutan y pasan cuando las soluciones cumplen el comportamiento esperado

#### Scenario: Análisis estático disponible
- **WHEN** un estudiante ejecuta `dart analyze` en la raíz del repositorio
- **THEN** el proyecto cuenta con configuración de análisis y el código del proyecto puede analizarse sin errores

### Requirement: Compatibilidad con flujo de ejecución directo
El espacio de prácticas y los módulos SHALL seguir siendo utilizables mediante ejecución directa con `dart run` sin depender de una aplicación/CLI interactiva.

#### Scenario: Ejecución directa de práctica
- **WHEN** un estudiante ejecuta una solución de práctica con `dart run`
- **THEN** el programa se ejecuta directamente y muestra el resultado del ejercicio sin iniciar una aplicación interactiva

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
