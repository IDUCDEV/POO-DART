# Design

## Context

El repo es un laboratorio educativo de Dart (SDK ^3.0.0) con estructura plana basada en scripts: `modules/NN-tema/{README.md,ejemplo.dart}` y `practicas/NN-tema/{reto.md,solucion.dart}` (ver `README.md`). Los ejemplos y prácticas se ejecutan con `dart run`; no hay `lib/`, `test/`, `analysis_options.yaml` ni dependencias de desarrollo. Las soluciones 01-05 son plantillas con TODO (no verificables automáticamente). Ver propuesta en `proposal.md` para motivación y alcance.

Restricciones observadas:
- Mantener convención `NN-tema` en kebab-case y el flujo `dart run` (README actual).
- No modificar módulos/prácticas 01-05.
- Sin app/CLI interactiva; contenido educativo en español.

## Goals / Non-Goals

**Goals:**
- Definir una ruta 06-13 que cubra los temas medio-avanzados acordados (POO + Dart moderno) con el mismo formato de módulo/práctica.
- Hacer verificables las prácticas nuevas (06-13) mediante `dart test`, con código importable desde `lib/`.
- Agregar lint/análisis (`analysis_options.yaml`) y documentar comandos.
- Preservar la ejecución directa de ejemplos/soluciones con `dart run`.

**Non-Goals:**
- No convertir el repo en app interactiva, paquete publicado ni framework.
- No agregar CI, cobertura obligatoria, ni tests para retos 01-05 (decisión confirmada).
- No reescribir/rediseñar módulos 01-05.
- No introducir dependencias externas más allá de `lints` y `test` (dev).

## Decisions

### 1) Mapa de módulos 06-13 (cobertura explícita)
- **Decisión:** Crear 8 módulos/prácticas con esta asignación:
  - `06-mixins-y-extensions`: mixins (`on`), composición de comportamiento; extensions.
  - `07-clases-abstractas-sealed`: clases abstractas avanzadas, interfaces implícitas/contratos, jerarquías selladas (`sealed`) y subtipos.
  - `08-generics-y-colecciones`: generics (clases/métodos/constraints), colecciones e iterables (`map/where/fold/reduce/Iterable`).
  - `09-composicion-y-solid`: composición vs herencia, polimorfismo avanzado por composición, SOLID (ejemplos concretos pequeños).
  - `10-patrones-diseno`: factory, strategy, observer (con contratos/interfaces).
  - `11-enums-records-pattern-matching`: enums con campos/métodos/comportamiento, records, pattern matching (`switch`/destructuring).
  - `12-null-safety-y-errores`: null safety (`?`, `!`, `late`, `required`, flow analysis/promoción), excepciones personalizadas y manejo de errores.
  - `13-async-streams`: `Future`, `async/await`, errores async, `Stream` (básico, listen/await for).
- **Rationale:** Cubre todo lo solicitado en grupos cohesivos y progresivos; cada tema queda verificable con ejemplos pequeños.
- **Alternativas:** más módulos granulares (más navegación, más overhead) o menos módulos más densos (peor claridad). Se elige 8 por equilibrio.

### 2) Soluciones 06-13 como referencia completa (A)
- **Decisión:** `practicas/06-13/solucion.dart` serán soluciones de referencia completas y ejecutables.
- **Rationale:** Permite verificación directa y sirve como material de estudio; evita ambigüedad de “plantilla + tests”.
- **Alternativa:** plantillas con TODO (B) — incompatible con verificación automática directa; descartada por confirmación del usuario.

### 3) Verificación solo para prácticas nuevas (A) con `lib/` + `test/`
- **Decisión:** Agregar `test/practicas/` con tests para 06-13; no crear tests para 01-05. Exponer lógica de prácticas 06-13 desde `lib/` (por ejemplo `lib/practicas/<tema>.dart`) para que los tests importen API estable; `solucion.dart` podrá importar/usar la misma implementación o delegar a ella.
- **Rationale:** Hace verificables las nuevas prácticas sin romper/reescribir el flujo histórico 01-05. `lib/` evita testear por stdout frágil.
- **Alternativas:** testear ejecutando procesos y parseando stdout (frágil), o testear solo 06-13 dentro de `practicas/` sin `lib/` (imports menos claros para `package:`). Se prefiere API importable.

### 4) Contrato de tests y estilo
- **Decisión:** Usar `package:test` con pruebas de comportamiento (AAA, nombres descriptivos en español). Los tests validan resultados/estados/efectos observables (no detalles internos irrelevantes). Los ejemplos pueden mantener `print` como demostración.
- **Rationale:** Verificación determinista y alineada al objetivo pedagógico.
- **Alternativa:** golden tests de stdout; descartada por fragilidad.

### 5) Tooling mínimo y compatible
- **Decisión:** Añadir `analysis_options.yaml` basado en `package:lints/recommended.yaml` (ajustes mínimos solo si son necesarios) y `dev_dependencies` (`lints`, `test`) en `pubspec.yaml`. Actualizar README con `dart analyze` y `dart test`.
- **Rationale:** Feedback estándar de Dart sin sobreconfiguración.
- **Alternativa:** reglas estrictas personalizadas; riesgo de fricción para repo educativo.

### 6) Compatibilidad de estructura
- **Decisión:** Mantener `dart run modules/.../ejemplo.dart` y `dart run practicas/.../solucion.dart`. `lib/` es soporte para tests/reutilización, no reemplaza scripts.
- **Rationale:** Cumple el flujo existente del README y el requisito de independencia.

## Risks / Trade-offs

- [Mayor superficie de mantenimiento (8 módulos + tests)] → Plantillas consistentes, alcance acotado por tema, verificación con `dart test`.
- [Confusión entre `lib/` y scripts ejecutables] → Documentar en README qué va en `lib/` (código testeable) y qué en `modules/`/`practicas/` (ejecución directa).
- [Tests acoplados a diseño de API] → Definir en cada reto una API mínima clara (nombres/tipos/funciones) y testear comportamiento.
- [Dart SDK ^3.0.0 y features modernas (sealed/records/patterns)] → Confirmar compatibilidad en implementación; si se requiere ajuste de constraint, declararlo como cambio explícito en implementación (no asumido aquí).

## Migration Plan

1. Agregar tooling (`pubspec.yaml` dev_dependencies, `analysis_options.yaml`) y estructura `lib/`/`test/`.
2. Crear módulos/prácticas 06-13 siguiendo convención y mapa de temas.
3. Implementar soluciones 06-13 y tests correspondientes.
4. Actualizar README y ejecutar `dart analyze` + `dart test` + smoke `dart run` de ejemplos.
5. Rollback: revertir el cambio completo (contenido nuevo y config) sin afectar 01-05.

## Open Questions

- Ninguna que bloquee la planificación (alcance, verificación y convención confirmados A/A). La ubicación exacta de archivos en `lib/` se fijará al implementar siguiendo la convención definida en este diseño.
