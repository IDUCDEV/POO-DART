# Spec Delta

## ADDED Requirements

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
