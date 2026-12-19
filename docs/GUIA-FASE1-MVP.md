# Guía práctica Fase 1 — De problema real a MVP (POO + Flutter/Dart + SDD/OpenSpec)

Guía reutilizable para cuando tengas una idea. Objetivo: aplicar **todos los libros de la Fase 1** y pasar de un problema real abstracto a un **MVP definido y luego construido**, sin saltar pasos.

## Reglas
- **Un solo proyecto hilo conductor**: la app que nace aquí evoluciona hasta Serverpod (Fase 3). Este repo queda como laboratorio de práctica.
- **70/30**: 70% construir, 30% leer. Cada etapa termina con un artefacto verificable.
- **Sin gate, no avanzas**: cada etapa tiene una condición de salida.
- **SDD con OpenSpec**: 1 cambio = 1 incremento (empezar por el slice MVP #1). No implementar sin spec + design + tasks. Si cambia el alcance, actualizar la spec antes del código.
- **Trazabilidad obligatoria**: `historia de usuario -> caso de uso -> escenario/spec -> tarea -> test/código -> evidencia`.

## Dónde encajan historias de usuario y casos de uso
| Artefacto | Qué responde | Etapa principal | OpenSpec |
|---|---|---|---|
| Historia de usuario | Necesidad/valor del usuario (“para qué”) | **Etapa 0** se redacta; **Etapa 3** se refina | `proposal.md` -> criterios en `specs/` |
| Caso de uso | Comportamiento del sistema (“qué hace el sistema”) | **Etapa 2** se define; **Etapa 3** se detalla; **Etapa 4** se implementa | `design.md` -> escenarios en `specs/` -> tareas en `tasks.md` |

---

## Etapas

### Etapa 0 — Captura del problema (MVP candidato)
- **Libros:** #5 Pragmatic Programmer, #0 Clean Code (criterio de claridad).
- **OpenSpec:** `openspec-new-change` -> `proposal.md`.
- **Actividades:**
  - Describir el problema en 5-6 líneas: quién, dolor, resultado deseado, contexto.
  - Redactar historias de usuario (formato: *Como [usuario], quiero [acción], para [valor]*).
  - Listar 3-5 reglas de negocio/invariantes.
  - Definir **dentro/fuera** del MVP (1 flujo principal).
- **Entregable:** `proposal.md`.
- **Gate:** el MVP es un solo flujo end-to-end, con valor real y alcance pequeño.

**Plantilla mínima (proposal):**
```md
## Problema
## Usuario y dolor
## Resultado esperado
## Historias de usuario (MVP)
- HU-01: Como ..., quiero ..., para ...
## Reglas de negocio / invariantes
## Alcance MVP (dentro)
## Fuera de alcance
## Riesgos / supuestos
```

### Etapa 1 — Modelado del dominio
- **Libros:** #1 OOTP, #8 DDD Distilled, #2 UML Distilled, #0 Clean Code (nombres).
- **OpenSpec:** `design.md` (sección dominio) + borrador de `specs/`.
- **Actividades:**
  - Definir lenguaje ubicuo.
  - Modelar entidades, value objects, agregados y estados.
  - Proteger invariantes por tipos (VOs, `sealed`/estados, constructores validados).
  - Hacer CRC + diagrama de clases + diagrama de estado/secuencia (Mermaid).
- **Entregable:** modelo de dominio + diagramas en `design.md`.
- **Gate:** cada regla de negocio tiene dueño (entidad/VO/agregado) y cada invariante tiene representación en el modelo.

**Plantilla mínima (design/dominio):**
```md
## Lenguaje ubicuo
## Entidades / Value Objects / Agregados
## Invariantes
## Diagrama de clases (Mermaid)
## Diagrama de estados/secuencia (Mermaid)
## Decisiones de modelado
```

### Etapa 2 — Arquitectura y contratos
- **Libros:** #9 Clean Architecture, #3 A Philosophy of Software Design, #2 UML Distilled.
- **OpenSpec:** completar `design.md` (arquitectura).
- **Actividades:**
  - Definir capas: **dominio / datos / presentación** (regla de dependencias hacia adentro).
  - Definir casos de uso (actor, entrada, salida, reglas, errores, puertos).
  - Definir puertos/interfaces (repositorios, reloj, servicios externos) y adaptadores previstos.
  - Dibujar diagrama de dependencias/capas y secuencia por caso de uso.
  - Escribir nota breve de complejidad (interfaces simples, ocultar detalles).
- **Entregable:** `design.md` con arquitectura + contratos.
- **Gate:** el dominio no depende de Flutter/IO/SDK externos; los casos de uso dependen de puertos, no de implementaciones.

**Plantilla mínima (caso de uso):**
```md
## CU-01: <nombre>
- Historia: HU-01
- Actor:
- Entrada:
- Salida (éxito):
- Errores/fallos:
- Reglas/invariantes:
- Puertos necesarios:
- Pasos principales:
```

### Etapa 3 — MVP definido (listo para implementar)
- **Libros:** #5 Pragmatic, #10 Refactoring (descomposición en pasos pequeños).
- **OpenSpec:** completar `specs/` + `tasks.md`.
- **Actividades:**
  - Convertir historias/casos de uso en escenarios verificables (Given/When/Then).
  - Elegir el **slice vertical #1** (end-to-end, mínimo valor usable).
  - Descomponer en tareas pequeñas, ordenadas y trazables a specs.
  - Definir criterios de aceptación y evidencia por tarea.
- **Entregable:** MVP definido (`specs/` + `tasks.md`).
- **Gate:** puedes implementar sin decidir diseño “en el aire”; cada tarea apunta a una spec/escenario.

**Plantilla mínima (spec/escenario):**
```md
## HU/CU
### Escenario: <nombre>
- Given ...
- When ...
- Then ...
### Criterios de aceptación
- [ ] ...
```

**Plantilla mínima (tasks):**
```md
- [ ] T1 (HU-01/CU-01/Esc-01): ...
  - Evidencia: test/diagrama/código
```

### Etapa 4 — Núcleo con TDD (dominio + casos de uso)
- **Libros:** #4 TDD en Dart, #6 Effective Dart, #8 DDD, #0 Clean Code.
- **OpenSpec:** `openspec-apply-change` (tareas de dominio/aplicación).
- **Actividades:**
  - Implementar VOs, entidades, reglas y casos de uso en **Dart puro**.
  - Ciclo red-green-refactor por comportamiento.
  - Modelar fallos esperados (excepciones de dominio o `Result`, según decisión).
  - Mantener `dart analyze` limpio y estilo Effective Dart.
- **Entregable:** núcleo de dominio/casos de uso + tests unitarios.
- **Gate:** invariantes cubiertas por tests; dominio sin UI/infra; tests verdes.

### Etapa 5 — MVP Flutter (slice vertical)
- **Libros:** #7 Flutter Engineering, #9 Clean Architecture, #5 Pragmatic, #6 Effective Dart.
- **OpenSpec:** `openspec-apply-change` (datos/presentación/integración).
- **Actividades:**
  - Crear app Flutter con capas `domain/ data/ presentation/` (o equivalente).
  - Implementar adaptadores (repositorio local/remoto según MVP), DI/composition root.
  - Construir UI del flujo principal.
  - Agregar tests de widget + tests de dominio/caso de uso (objetivo 10-15).
  - Configurar CI, lints, format y pre-commit/scripts.
- **Entregable:** app Flutter ejecutable/reproducible + CI verde.
- **Gate:** flujo end-to-end funciona; CI verde en push; regla de dependencias respetada.

### Etapa 6 — Refactor y cierre (Fase 1 completa)
- **Libros:** #10 Refactoring, #3 PoSD, #0 Clean Code.
- **OpenSpec:** `openspec-verify-change` -> `openspec-archive-change`.
- **Actividades:**
  - Refactors pequeños (antes/después) simplificando interfaces.
  - Registrar ADRs breves (decisiones reales del producto).
  - Aplicar checklist Clean Code.
  - Verificar trazabilidad: historias -> casos de uso -> specs -> tests -> código.
- **Entregable:** MVP consolidado + ADRs + diagramas + demo/build.
- **Gate:** checklist de Fase 1 cumplida; base lista para Fase 2 (Docker/Postgres) y Fase 3 (Serverpod).

---

## Checklist final (Definición de “hecho” Fase 1)
- [ ] App Flutter publicada (APK interno/TestFlight) o ejecutable reproducible.
- [ ] Capas separadas (dominio/datos/presentación) y regla de dependencias respetada.
- [ ] Tests unitarios de dominio + tests de widget + CI verde en cada push.
- [ ] Modelo de dominio con value objects e invariantes protegidas por tipos.
- [ ] Diagramas (CRC/clases/secuencia/capas) + ADRs breves en el repo.
- [ ] Puedes explicar cualquier línea de código (propio o generado por IA).

## Cobertura rápida de libros Fase 1
- #0 Clean Code: checklist en cada refactor (todas las etapas).
- #1 OOTP: Etapa 1 (CRC/modelado).
- #2 UML Distilled: Etapas 1-2 (clases/estado/secuencia/dependencias).
- #3 A Philosophy of Software Design: Etapas 2 y 6 (interfaces simples/complejidad).
- #4 TDD en Dart: Etapa 4 (red-green-refactor).
- #5 Pragmatic Programmer: Etapas 0,3,5 (alcance, slices, CI/scripts/automatización).
- #6 Effective Dart: Etapas 4-5 (`dart analyze`, estilo consistente).
- #7 Flutter Engineering: Etapa 5 (app en capas, tests, calidad).
- #8 DDD Distilled: Etapas 1 y 4 (VOs, agregados, invariantes).
- #9 Clean Architecture: Etapas 2 y 5 (capas, puertos, dependencias).
- #10 Refactoring: Etapas 3 y 6 (pasos pequeños, antes/después).
