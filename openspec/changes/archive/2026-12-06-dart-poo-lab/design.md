# Design

## Context

Proyecto vacío (sin código Dart ni specs previas) destinado a estudio personal. Ver `proposal.md` (Why) para la motivación: crear un repositorio de aprendizaje de POO en Dart, no una app/CLI interactiva. Restricciones: contenido ejecutable localmente con Dart SDK; estructura simple y ampliable; sin dependencias externas salvo necesidad explícita.

## Goals / Non-Goals

**Goals:**
- Definir una estructura de carpetas clara y repetible para `modules/` y `practicas/`.
- Hacer que cada módulo sea autocontenido: explicación + diagrama + ejemplo ejecutable (`dart run`).
- Facilitar agregar nuevos módulos/prácticas siguiendo la misma convención.

**Non-Goals:**
- App/CLI interactiva, menús, rutas o estado de aplicación.
- Validación automática/calificación de prácticas, backend o persistencia.
- Frameworks (Flutter) o dependencias externas por defecto.

## Decisions

1. **Estructura por tema (módulo = carpeta autocontenida)**
   - Decisión: `modules/<NN-kebab-topic>/` con `README.md` y `ejemplo.dart` (punto de entrada ejecutable). `practicas/<NN-kebab-topic>/` con `reto.md` y espacio para `solucion.dart`.
   - Rationale: mapea 1:1 con conceptos de POO y con los requisitos de specs; fácil de navegar y ejecutar de forma aislada.
   - Alternativas: un solo paquete con `bin/` por tema (más "Dart package" pero menos didáctico/visible); notebooks (requieren tooling extra).

2. **Convención de nombres numerada en kebab-case**
   - Decisión: prefijo numérico de dos dígitos + nombre del concepto (`01-clases-objetos`, `02-encapsulamiento`, `03-herencia`, `04-polimorfismo`, `05-abstraccion-interfaces`). Mismo id en `modules/` y `practicas/`.
   - Rationale: orden de aprendizaje explícito y vínculo directo módulo↔práctica.
   - Alternativa: nombres sin número (pierde orden didáctico).

3. **Diagramas dentro del README (ASCII/Mermaid)**
   - Decisión: diagramas embebidos en `README.md` (ASCII y/o Mermaid) en vez de imágenes binarias.
   - Rationale: versionables, sin tooling de imagen, legibles en terminal/editor; cubre "crear diagramas" del pedido.
   - Alternativa: imágenes PNG/SVG generadas (más ricas pero requieren herramienta y rompen la simplicidad).

4. **Ejecución directa con `dart run` y `pubspec.yaml` mínimo en raíz**
   - Decisión: incluir `pubspec.yaml` mínimo (nombre/entorno SDK) en la raíz para ejecución consistente (`dart run modules/<tema>/ejemplo.dart`); sin paquetes externos.
   - Rationale: proyecto Dart reconocible y ejecutable de forma uniforme; mantiene puerta abierta a tests futuros sin forzarlos.
   - Alternativa: scripts sueltos sin `pubspec.yaml` (funciona para casos simples, pero menos consistente) ; un paquete por módulo (sobrecarga innecesaria).

5. **Alcance del contenido inicial**
   - Decisión: 5 módulos iniciales (clases/objetos, encapsulamiento, herencia, polimorfismo, abstracción/interfaces), cada uno con su práctica correspondiente. Contenido en español (coherente con el pedido del usuario).
   - Rationale: cubre el núcleo de POO; plantilla repetible para ampliar.
   - Alternativa: más temas (mixins, generics) — diferible como extensión.

## Risks / Trade-offs

- [Ejemplos sin `pubspec` por módulo] → un solo `pubspec.yaml` raíz; documentar comando `dart run` en cada README.
- [Diagramas Mermaid no se renderizan en todo visor] → incluir también versión ASCII simple o asegurar que el Mermaid sea básico; el README sigue siendo útil en texto plano.
- [Alcance "aprendizaje" puede crecer sin límite] → convención fija (estructura/plantilla) para que agregar módulos sea mecánico.
- [Suposición: Dart SDK instalado] → anotar prerequisito en README raíz.

## Open Questions

- Ninguna que bloquee specs o el desglose de tareas. (Idioma del contenido asumido en español según la conversación; nombres de carpetas en kebab-case técnico.)
