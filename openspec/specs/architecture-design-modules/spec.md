# architecture-design-modules Specification

## Purpose

Definir un tier de módulos de aprendizaje sobre diseño de arquitectura, modelado de errores e invariantes y patrones de diseño, posterior a la ruta 01-21 y sin alterar el contenido existente.

## Requirements

### Requirement: Estructura del tier de arquitectura

El sistema SHALL organizar los módulos de arquitectura en `modules/` como subdirectorios numerados 22 a 25 con nombre en kebab-case, siguiendo la convención del resto del repositorio.

#### Scenario: Tier disponible

- **WHEN** un estudiante explora el directorio `modules/`
- **THEN** encuentra cuatro subdirectorios nuevos identificados del 22 al 25 con la misma convención de nombre que los módulos existentes

#### Scenario: Temas del tier

- **WHEN** un estudiante revisa los nombres de los módulos 22 a 25
- **THEN** identifica un módulo para inyección de dependencias y composición, uno para arquitectura por capas con puertos y adaptadores, uno para errores como valores e invariantes, y uno para patrones estructurales y de comportamiento

### Requirement: Contenido mínimo del módulo de arquitectura

Cada módulo 22-25 SHALL incluir un `README.md` con objetivo, conceptos clave, un diagrama del diseño, una sección de cuándo no aplicar el enfoque, errores comunes y al menos una pregunta de autoevaluación.

#### Scenario: Lectura de un módulo

- **WHEN** un estudiante abre el `README.md` de un módulo 22-25
- **THEN** dispone de objetivo, conceptos clave, diagrama, límites del enfoque, errores comunes y una autoevaluación

#### Scenario: Diagrama presente

- **WHEN** un estudiante lee el `README.md` de un módulo 22-25
- **THEN** encuentra un diagrama en Mermaid o ASCII que representa las relaciones entre los colaboradores del diseño explicado

### Requirement: Ejemplo ejecutable por módulo

Cada módulo 22-25 SHALL proveer un `ejemplo.dart` que se ejecute con `dart run` y demuestre el concepto del módulo sin requerir una aplicación interactiva.

#### Scenario: Ejecución del ejemplo

- **WHEN** un estudiante ejecuta `dart run modules/<NN-tema>/ejemplo.dart`
- **THEN** el programa corre localmente y muestra una salida que evidencia el concepto de diseño del módulo

### Requirement: Profundidad de diseño más allá de la sintaxis

Los ejemplos de los módulos 22-25 SHALL mostrar decisiones de diseño y sus contrapartidas, no solo la mecánica del lenguaje.

#### Scenario: Contrapartida documentada

- **WHEN** un estudiante revisa un módulo 22-25
- **THEN** encuentra al menos una situación concreta en la que el enfoque presentado no conviene y una alternativa más simple

#### Scenario: Errores comunes

- **WHEN** un estudiante revisa la sección de errores comunes de un módulo 22-25
- **THEN** encuentra al menos dos fallos frecuentes de diseño con una explicación de cómo evitarlos

### Requirement: Índice de la ruta extendida

El repositorio SHALL documentar el tier 22-25 en un archivo nuevo `docs/RUTA-EXTENDIDA.md` con el tema de cada módulo, su relación con la ruta 01-21 y los comandos para ejecutar ejemplos y verificación.

#### Scenario: Ruta visible sin editar el README existente

- **WHEN** un estudiante abre `docs/RUTA-EXTENDIDA.md`
- **THEN** encuentra los módulos 22 a 25 descritos y enlazados a sus directorios y comandos

#### Scenario: Comandos documentados

- **WHEN** un estudiante sigue los comandos del índice
- **THEN** los comandos funcionan desde la raíz del repositorio

### Requirement: Compatibilidad con la ruta existente

La incorporación del tier 22-25 SHALL dejar intactos los módulos, prácticas, proyectos, APIs, tests y documentación existentes.

#### Scenario: Contenido previo sin cambios

- **WHEN** se revisa el historial de cambios del tier
- **THEN** ningún archivo de `modules/01-*` a `modules/21-*`, `practicas/01-*` a `practicas/21-*`, `lib/`, `test/` ni `README.md` aparece modificado o eliminado

#### Scenario: Verificación base en verde

- **WHEN** se ejecuta `dart analyze` y `dart test` en la raíz tras agregar el tier
- **THEN** el análisis no reporta issues y la suite existente sigue pasando sin modificaciones

### Requirement: Sin dependencias de runtime para el tier

Los módulos 22-25 SHALL implementarse solo con la SDK de Dart, sin incorporar dependencias de runtime nuevas.

#### Scenario: Dependencias del proyecto

- **WHEN** se inspecciona `pubspec.yaml`
- **THEN** no hay dependencias de runtime nuevas y las dependencias de desarrollo siguen siendo las existentes
