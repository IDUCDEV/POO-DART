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
