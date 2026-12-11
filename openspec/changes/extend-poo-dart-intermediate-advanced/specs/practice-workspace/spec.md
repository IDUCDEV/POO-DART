# Spec Delta

## ADDED Requirements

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
