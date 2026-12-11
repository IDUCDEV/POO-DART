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
