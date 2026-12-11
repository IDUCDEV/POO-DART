# Design

## Context

Ver `proposal.md` para la motivación. El repositorio es un laboratorio educativo Dart (SDK 3.14.0, `environment.sdk: ^3.3.0`) con estructura plana y verificable: `modules/NN-tema/{README.md,ejemplo.dart}`, `practicas/NN-tema/{reto.md,solucion.dart}`, APIs importables en `lib/practicas/` y tests en `test/practicas/`. La suite actual (01-21) pasa con `dart test` y `dart analyze` está limpio. `analysis_options.yaml` activa `strict-casts`, `strict-inference` y `strict-raw-types`. Solo `lints` y `test` son dev_dependencies.

Restricciones que condicionan el diseño:
- No modificar el contenido de 01-21.
- Sin dependencias nuevas (JSON manual, dobles manuales, `dart:isolate`).
- Contenido educativo en español y convención `NN-nombre` en kebab-case.
- Todo verificable con `dart analyze`, `dart test` y `dart run`.

## Goals / Non-Goals

**Goals:**
- Definir un tier aplicado de 6 proyectos progresivos que integren los conceptos de 01-21.
- Entregar por proyecto: enunciado con requisitos y diagramas, rúbrica, esqueleto de partida, solución ejecutable y tests de aceptación.
- Mantener la suite completa en verde y sin dependencias de runtime.
- Entrenar diseño previo al código: modelado de dominio, contratos, flujo y criterios de aceptación.

**Non-Goals:**
- No agregar Flutter, apps interactivas, DI frameworks ni `build_runner`.
- No introducir `json_serializable`, `freezed` ni `mocktail`.
- No modificar módulos, prácticas ni APIs de 01-21.
- No convertir el repo en un paquete publicado.

## Decisions

### 1) Estructura del tier aplicado

- **Decisión:** por cada proyecto `NN-nombre`:
  - `proyectos/NN-nombre/enunciado.md` — contexto, requisitos, reglas, criterios y diagramas Mermaid.
  - `proyectos/NN-nombre/rubrica.md` — checklist de evaluación.
  - `proyectos/NN-nombre/starter/<archivo>.dart` — API pública con `UnimplementedError` y TODOs.
  - `proyectos/NN-nombre/solucion/<archivo>.dart` — demo ejecutable que importa la API de `lib/proyectos/`.
  - `lib/proyectos/<archivo>.dart` — implementación de referencia importable por los tests.
  - `test/proyectos/NN_<archivo>_test.dart` — tests de aceptación (verdes sobre la referencia).
- **Rationale:** separa el espacio del estudiante (`starter/`) de la referencia verificable (`lib/` + `test/`), mantiene la suite global en verde y conserva la convención del repositorio.
- **Alternativas:** tests rojos dentro de `test/` (romperían la suite), proyectos en paquetes separados (complejidad innecesaria) o solo enunciado sin solución (pierde la referencia).

### 2) Mapa de los 6 proyectos

- **Decisión:**
  1. `01-sistema-biblioteca`: value objects (`ISBN`, `SocioId`), `EstadoPrestamo` sealed, reglas de préstamo, `MultaPolicy` (strategy), repositorios en memoria y catálogo JSON; reloj inyectable para tests deterministas.
  2. `02-checkout-ecommerce`: `Dinero` con operadores, descuentos por estrategia, `Pedido`/eventos sealed con JSON, servicio de checkout con `Stream<EstadoPedido>` y repo fake.
  3. `03-kanban-reactivo`: tablero/columnas/tarjetas, command pattern con undo/redo, `StreamController.broadcast`, observer y persistencia JSON.
  4. `04-motor-reservas`: `RangoFechas` con solapamiento, `Reserva`, política de precios por temporada, idempotencia y cancelación con reembolso.
  5. `05-procesador-pedidos`: cola con backpressure, validación/total CPU-bound en isolates y `Reporte` agregado; cargas pequeñas y deterministas.
  6. `06-capstone-guiado`: dominios a elegir (banco/hospital/transporte), casos de uso, diagramas, mini-ADR, implementación por capas y tests; solución de referencia para una opción.
- **Rationale:** progresión de dominio → patrones/streams → concurrencia → diseño abierto; cada proyecto reutiliza explícitamente temas de los módulos.
- **Alternativas:** 3 proyectos muy grandes (menos repetición) u 8 cortos (menos profundidad), descartadas por equilibrio.

### 3) API de referencia por proyecto

- **Decisión:** exponer APIs pequeñas y estables en `lib/proyectos/`:
  - `biblioteca.dart`: `ISBN`, `SocioId`, `Dinero`, `EstadoPrestamo`, `Libro`, `Socio`, `Prestamo`, `MultaPolicy`, `Biblioteca`, `Reloj`.
  - `checkout.dart`: `Dinero`, `Producto`, `LineaCarrito`, `PoliticaDescuento`, `Pedido`, `EstadoPedido`, `ServicioCheckout`.
  - `kanban.dart`: `Tarjeta`, `Columna`, `Tablero`, `Comando`, `HistorialComandos`, `EventoTablero`.
  - `reservas.dart`: `RangoFechas`, `Recurso`, `Reserva`, `PoliticaPrecio`, `MotorReservas`, `ResultadoReserva`.
  - `procesador_pedidos.dart`: `Pedido`, `Reporte`, `ColaProcesamiento`, `procesarPedidos`.
  - `capstone.dart`: un dominio bancario acotado (`Cuenta`, `Transaccion`, `ServicioBanco`, `PoliticaComision`) como referencia.
- **Rationale:** contratos acotados que permiten tests de comportamiento sin acoplarse a la implementación.
- **Alternativas:** APIs exhaustivas (más realismo, mucho mantenimiento) o sin `lib/` (tests frágiles por stdout).

### 4) Diagramas provistos

- **Decisión:** el `enunciado.md` incluye diagramas Mermaid de clases, secuencia y estados según el proyecto, para estudiar el diseño antes de implementar.
- **Rationale:** entrena la lectura de diseño y reduce la ambigüedad del problema.
- **Alternativas:** exigir que el estudiante produzca los diagramas (válido como reto, pero aquí se eligió provistos para estudiar).

### 5) Esqueleto de partida basado en contrato

- **Decisión:** el `starter/` declara las clases/funciones públicas con `UnimplementedError` y TODOs; la solución de referencia y sus tests definen el contrato verificable.
- **Rationale:** el estudiante implementa guiándose por el contrato sin que la suite global dependa de su progreso.
- **Alternativas:** starter vacío (menos guía) o starter completo (no hay ejercicio).

### 6) Tests deterministas y sin dependencias

- **Decisión:** tests de comportamiento con `package:test`; fechas mediante `Reloj` inyectable; streams con secuencias deterministas (`Stream.fromIterable`, `emitsInOrder`); isolates con cargas pequeñas; JSON escrito a mano.
- **Rationale:** evita flakiness y respeta la restricción de no agregar dependencias.
- **Alternativas:** `fake_async`/`mocktail` (dependencias nuevas) o esperas reales largas (flakiness).

### 7) Enfoque del delta de specs

- **Decisión:** crear la capability nueva `applied-projects` con `## ADDED Requirements`.
- **Rationale:** el tier aplicado es una responsabilidad nueva; no se reescriben requisitos existentes.
- **Alternativas:** ampliar `practice-workspace` (mezclaría retos pequeños con proyectos completos).

## Risks / Trade-offs

- [Alcance amplio de 6 proyectos] → cada uno acotado a un dominio y una API pequeña; verificación incremental por proyecto.
- [Tests de tiempo/fechas] → `Reloj` inyectable y fechas fijas; sin depender del reloj real.
- [Concurrencia variable] → cargas pequeñas y aserciones de resultado, no de tiempos.
- [Duplicación starter/referencia] → el starter solo declara contratos; la lógica vive en la referencia.
- [Serialización manual verbosa] → modelos pequeños y un caso polimórfico acotado.

## Migration Plan

1. Crear la estructura `proyectos/`, `lib/proyectos/` y `test/proyectos/`.
2. Implementar la referencia en `lib/proyectos/` por proyecto y sus tests de aceptación.
3. Crear `enunciado.md`, `rubrica.md`, `starter/` y `solucion/` por proyecto.
4. Actualizar `README.md` con el tier aplicado y comandos.
5. Verificar `dart analyze`, `dart test` y smoke runs de las demos.
6. Rollback: eliminar los directorios/archivos nuevos; 01-21 no se tocan.

## Open Questions

Ninguna que bloquee la planificación. El nombre exacto de cada archivo se fija al implementar siguiendo la convención del punto 1.
