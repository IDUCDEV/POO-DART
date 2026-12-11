# Spec Delta

## ADDED Requirements

### Requirement: Cobertura de conceptos POO y Dart de nivel medio-avanzado
El repositorio SHALL incluir módulos de aprendizaje adicionales (06-13) que cubran POO y Dart moderno a nivel medio-avanzado: mixins, clases abstractas avanzadas/sealed (Dart 3), generics, composición vs herencia, polimorfismo avanzado, interfaces implícitas, enums con comportamiento, patrones (factory/strategy/observer), principios SOLID, null safety en profundidad, collections/iterables, extensions, records, pattern matching, async/await/Streams/Futures y manejo de errores/excepciones.

#### Scenario: Conjunto medio-avanzado disponible
- **WHEN** un estudiante revisa los módulos disponibles después de los fundamentos
- **THEN** encuentra módulos numerados consecutivos (06-13) que cubren los temas medio-avanzados definidos

#### Scenario: Módulo medio-avanzado ejecutable
- **WHEN** un estudiante ejecuta el ejemplo de un módulo 06-13 con `dart run`
- **THEN** el programa corre localmente y muestra una salida que evidencia el concepto del módulo
