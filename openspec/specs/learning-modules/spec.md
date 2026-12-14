# learning-modules Specification

## Purpose

Define módulos de aprendizaje de POO en Dart que expliquen cada concepto con un diagrama y un ejemplo ejecutable de forma consistente.

## Requirements

### Requirement: Estructura de módulo de aprendizaje
El sistema SHALL organizar cada tema de POO como un módulo independiente dentro de `modules/`, identificado con una convención de nombre consistente (prefijo numérico y nombre en kebab-case), de modo que los módulos sean navegables y ampliables.

#### Scenario: Módulo presente en el directorio de módulos
- **WHEN** un estudiante explora el directorio `modules/`
- **THEN** encuentra cada tema de POO en su propio subdirectorio con un nombre que sigue la convención definida

### Requirement: Contenido mínimo de un módulo
Cada módulo SHALL incluir una explicación del concepto en un `README.md` y un ejemplo de código Dart que ilustre el concepto.

#### Scenario: Módulo completo
- **WHEN** un estudiante abre un módulo
- **THEN** dispone de un `README.md` con la explicación del concepto y de al menos un archivo `.dart` con un ejemplo relacionado

### Requirement: Diagrama del concepto
El `README.md` de cada módulo SHALL incluir un diagrama que represente el concepto de POO trabajado (por ejemplo en ASCII o Mermaid) para apoyar la comprensión visual.

#### Scenario: Visualización del concepto
- **WHEN** un estudiante lee el `README.md` de un módulo
- **THEN** puede ver un diagrama que representa las relaciones o la estructura del concepto explicado

### Requirement: Ejemplo ejecutable
Cada módulo SHALL proveer un ejemplo ejecutable con el Dart SDK (`dart run`) que demuestre el concepto sin requerir una aplicación interactiva.

#### Scenario: Ejecución del ejemplo
- **WHEN** un estudiante ejecuta el ejemplo del módulo con `dart run`
- **THEN** el programa corre localmente y muestra una salida que evidencia el concepto de POO del módulo

### Requirement: Cobertura de conceptos POO iniciales
El repositorio SHALL incluir módulos iniciales para los conceptos fundamentales de POO: clases y objetos, encapsulamiento, herencia, polimorfismo, y abstracción/interfaces.

#### Scenario: Conjunto inicial disponible
- **WHEN** un estudiante revisa los módulos disponibles
- **THEN** encuentra un módulo para cada uno de los cinco conceptos fundamentales listados

### Requirement: Cobertura de conceptos POO y Dart de nivel medio-avanzado
El repositorio SHALL incluir módulos de aprendizaje adicionales (06-13) que cubran POO y Dart moderno a nivel medio-avanzado: mixins, clases abstractas avanzadas/sealed (Dart 3), generics, composición vs herencia, polimorfismo avanzado, interfaces implícitas, enums con comportamiento, patrones (factory/strategy/observer), principios SOLID, null safety en profundidad, collections/iterables, extensions, records, pattern matching, async/await/Streams/Futures y manejo de errores/excepciones.

#### Scenario: Conjunto medio-avanzado disponible
- **WHEN** un estudiante revisa los módulos disponibles después de los fundamentos
- **THEN** encuentra módulos numerados consecutivos (06-13) que cubren los temas medio-avanzados definidos

#### Scenario: Módulo medio-avanzado ejecutable
- **WHEN** un estudiante ejecuta el ejemplo de un módulo 06-13 con `dart run`
- **THEN** el programa corre localmente y muestra una salida que evidencia el concepto del módulo

### Requirement: Cobertura de conceptos avanzados
El repositorio SHALL incluir módulos avanzados numerados 14 a 21 que cubran: igualdad, inmutabilidad y value objects; sobrecarga de operadores y clases callable; genéricos avanzados; streams avanzados; isolates y concurrencia; serialización JSON; testing y dobles de prueba; y extension types con seguridad de tipos.

#### Scenario: Conjunto avanzado disponible
- **WHEN** un estudiante explora el directorio `modules/`
- **THEN** encuentra un subdirectorio por cada tema avanzado (14 a 21) con la misma convención de nombre que los módulos existentes

#### Scenario: Profundidad del tema
- **WHEN** un estudiante abre un módulo avanzado
- **THEN** el `README.md` enumera los conceptos clave del tema con un diagrama y el `ejemplo.dart` ejecutable demuestra esos conceptos con código que va más allá de una introducción

### Requirement: Ruta de aprendizaje avanzada documentada
El `README.md` SHALL documentar la ruta 14-21 como continuación de la ruta 01-13, indicando el tema de cada módulo y los comandos para ejecutar ejemplos y verificación.

#### Scenario: Ruta visible
- **WHEN** un estudiante lee el `README.md`
- **THEN** encuentra los módulos 14 a 21 listados después del nivel 06-13 con una descripción breve de cada tema

#### Scenario: Comandos documentados
- **WHEN** un estudiante sigue los comandos documentados para ejecutar ejemplos o tests
- **THEN** los comandos funcionan desde la raíz del repositorio

### Requirement: Compatibilidad con módulos existentes
Los módulos y prácticas 01-13 SHALL permanecer sin cambios de contenido y seguir siendo ejecutables y verificables tras agregar la ruta avanzada.

#### Scenario: Regresión de la ruta existente
- **WHEN** se ejecuta un ejemplo de 01-13 y la suite de tests existente
- **THEN** el ejemplo corre y los tests siguen pasando sin modificaciones

#### Scenario: Contenido previo intacto
- **WHEN** se revisan los archivos de `modules/01-*` a `modules/13-*` y `practicas/01-*` a `practicas/13-*`
- **THEN** su contenido no ha sido reescrito ni eliminado por este cambio

### Requirement: Requisito de SDK para contenido avanzado
El repositorio SHALL declarar un límite inferior de SDK de Dart 3.3 o superior para que las características avanzadas del lenguaje (extension types) compilen.

#### Scenario: Declaración de SDK
- **WHEN** se inspecciona `pubspec.yaml`
- **THEN** el constraint de `environment.sdk` tiene un límite inferior mayor o igual a 3.3

#### Scenario: Compilación del contenido avanzado
- **WHEN** se ejecuta `dart analyze` con un SDK compatible
- **THEN** los módulos y soluciones avanzadas, incluido el de extension types, analizan sin errores
