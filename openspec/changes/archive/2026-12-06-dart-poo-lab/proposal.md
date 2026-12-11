# Proposal

## Why

Se necesita un espacio de estudio en Dart para aprender y practicar Programación Orientada a Objetos (POO) de forma estructurada. Hoy el proyecto está vacío; este cambio define un repositorio de aprendizaje (no una app/CLI interactiva) con módulos temáticos y un área dedicada a prácticas.

## What Changes

- Crear la estructura base del repositorio de estudio en Dart (opción B confirmada por el usuario): sin lógica de producto ni interfaz interactiva.
- Añadir un directorio `modules/` organizado por temas de POO; cada módulo incluye un `README.md` (concepto + diagrama), un `ejemplo.dart` ejecutable y metadatos mínimos para su ejecución.
- Añadir un directorio `practicas/` organizado por módulo para resolver retos, con espacio para enunciados y soluciones del estudiante.
- Definir una convención/nomenclatura común para módulos y prácticas (numeración, nombres en kebab-case) que permita ampliar el contenido.
- Incluir la configuración mínima de proyecto Dart (`pubspec.yaml`) cuando sea necesaria para ejecutar ejemplos de forma consistente (`dart run`).
- Módulos POO iniciales previstos (contenido de aprendizaje): clases/objetos, encapsulamiento, herencia, polimorfismo, abstracción/interfaces. (Suposición razonable; ampliable.)

## Capabilities

### New Capabilities
- `learning-modules`: Módulos de aprendizaje de POO en Dart, cada uno con explicación, diagrama (ASCII/Mermaid en README) y ejemplo ejecutable (`dart run`) que ilustra el concepto.
- `practice-workspace`: Espacio de prácticas organizado por módulo para enunciados y soluciones del estudiante, vinculado a los módulos de aprendizaje.

### Modified Capabilities
<!-- Ninguna. No existen specs previas en openspec/specs/. -->

## Impact

- Código/contenido afectado: nueva estructura de directorios (`modules/`, `practicas/`) y archivos de contenido/ejemplo Dart; posible `pubspec.yaml` en la raíz.
- APIs/sistemas: ninguno (no hay API ni app interactiva). Ejecución local mediante Dart SDK (`dart run`).
- Dependencias: Dart SDK; sin dependencias externas previstas salvo que un módulo lo requiera explícitamente (a registrar en su momento).
- Alcance excluido (confirmado): app/CLI interactiva, menús, persistencia, validación automática de prácticas o lógica de producto.
