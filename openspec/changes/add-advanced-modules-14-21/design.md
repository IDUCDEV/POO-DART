# Design

## Context

Ver `proposal.md` para la motivación. El repositorio es un laboratorio educativo Dart (SDK instalado 3.14.0) con estructura plana: `modules/NN-tema/{README.md,ejemplo.dart}`, `practicas/NN-tema/{reto.md,solucion.dart}`, `lib/practicas/solucion_NN_*.dart` y `test/practicas/reto_NN_*_test.dart`. La ruta existente 06-13 ya es verificable con `dart test`; `analysis_options.yaml` usa `package:lints/recommended.yaml` con `strict-casts`, `strict-inference` y `strict-raw-types`. `pubspec.yaml` declara `environment.sdk: ^3.0.0` y solo `lints`/`test` como dev_dependencies.

Restricciones que condicionan el diseño:
- Mantener la convención `NN-tema` en kebab-case y el flujo `dart run` por módulo.
- No reescribir el contenido de 01-13.
- Contenido educativo en español.
- Sin dependencias nuevas (decisión del usuario): JSON manual y dobles de prueba manuales.

## Goals / Non-Goals

**Goals:**
- Definir el tier avanzado 14-21 con cobertura explícita y progresiva de Dart moderno + POO avanzada.
- Mantener el mismo formato de módulo/práctica que 06-13, con API importable y tests deterministas.
- Habilitar `extension types` subiendo el límite inferior de SDK a 3.3.
- Preservar la ejecución directa (`dart run`) y la verificación opcional (`dart test`).

**Non-Goals:**
- No agregar arquitectura por capas, DI, CLI ni Flutter (queda para un cambio posterior).
- No introducir `build_runner`, `json_serializable`, `freezed` ni `mocktail`.
- No modificar specs, módulos ni prácticas 01-13.
- No convertir el repo en paquete publicado ni app interactiva.

## Decisions

### 1) Mapa de módulos 14-21
- **Decisión:** crear 8 módulos con esta asignación:
  - `14-igualdad-inmutabilidad-value-objects`: contrato `==`/`hashCode`/`identical`, `Object.hash`, inmutabilidad (`final`, `List.unmodifiable`), `copyWith`, `Comparable`, objetos como claves de `Map`/`Set`.
  - `15-operadores-y-clases-callable`: operadores aritméticos/comparación/index (`+ - * == < []`), `call()`, coherencia con igualdad.
  - `16-genericos-avanzados`: bounds/constraints, métodos y typedefs genéricos, covarianza, `covariant`, factories genéricas.
  - `17-streams-avanzados`: `StreamController` (single/broadcast), `StreamSubscription`, `transform`/`expand`, manejo de errores, `Completer`, `Future.wait/any/timeout`.
  - `18-isolates-concurrencia`: `Isolate.run`, `Isolate.spawn`, `SendPort`/`ReceivePort`, paso de mensajes, ausencia de memoria compartida.
  - `19-serializacion-json`: `dart:convert`, `fromJson`/`toJson` manual, anidados/listas, JSON polimórfico con `sealed` + `switch`, validación defensiva.
  - `20-testing-y-dobles-de-prueba`: `group`/`setUp`/`tearDown`, matchers, `throwsA`, matchers async, fakes/stubs/spies manuales, TDD.
  - `21-extension-types-seguridad-tipos`: extension types, `implements`, newtype (`UserId`, `Email`), validación, límites (solo estático), `typedef` vs extension type.
- **Rationale:** replica la densidad de 06-13 (8 módulos) y cubre los huecos identificados sin solaparse con lo existente.
- **Alternativas:** un solo módulo "Dart avanzado" (demasiado denso, peor navegación) o 12 módulos con arquitectura (excede el alcance acordado).

### 2) Estructura de archivos por módulo
- **Decisión:** por cada `NN` nuevo:
  - `modules/NN-tema/README.md` (objetivo, conceptos clave, diagrama Mermaid, comando de ejecución).
  - `modules/NN-tema/ejemplo.dart` (script ejecutable con `main`).
  - `practicas/NN-tema/reto.md` (consigna + criterios de aceptación).
  - `practicas/NN-tema/solucion.dart` (script que importa la API de `lib/`).
  - `lib/practicas/solucion_NN_<tema_snake_case>.dart` (API importable por tests).
  - `test/practicas/reto_NN_<tema_snake_case>_test.dart` (tests de comportamiento, AAA y nombres en español).
- **Rationale:** es exactamente el patrón de 06-13, ya validado; evita que los tests dependan de stdout.
- **Alternativas:** testear por proceso/stdout (frágil) o poner la lógica en `practicas/` sin `lib/` (imports menos claros).

### 3) API mínima por módulo (contratos testeables)
- **Decisión:** exponer en `lib/` una API pequeña y estable por reto:
  - 14: `Dinero` (valor, moneda, `+`, `compareTo`, `==`/`hashCode`, `copyWith`), `Direccion` inmutable.
  - 15: `Fraccion` normalizada con `+ - * == < []` y `call()`.
  - 16: `Repositorio<T extends Entidad>`, `Resultado<T>`, `agruparPor<T, K>`.
  - 17: `Buscador` (stream de resultados y errores), `cargarTodo` (`Future.wait`) y utilidades de `Completer`.
  - 18: `contarPrimos(int limite)` vía `Isolate.run` y `procesarEnIsolate` con `SendPort`/`ReceivePort`.
  - 19: `Evento` sealed (`InicioSesion`, `Compra`) con `toJson`/`fromJson` discriminado y excepción de dominio ante JSON inválido.
  - 20: `ServicioCarrito` con interfaz `RepositorioProductos` y un fake para tests.
  - 21: `UserId` y `Email` como extension types con factories validadoras y funciones tipadas.
- **Rationale:** permite tests de comportamiento sin acoplarse a detalles internos y deja claro qué debe construir el estudiante.
- **Alternativas:** APIs ricas por módulo (más realismo pero más mantenimiento y más superficie de test).

### 4) SDK mínimo `^3.3.0`
- **Decisión:** subir `environment.sdk` de `^3.0.0` a `^3.3.0`.
- **Rationale:** el lenguaje por defecto lo fija el límite inferior del constraint; con `^3.0.0` el módulo 21 (extension types, Dart 3.3+) no compila. El SDK instalado es 3.14.0 y no hay consumidores externos (`publish_to: none`).
- **Alternativas:** `// @dart=3.3` por archivo (frágil y confuso), eliminar extension types (pierde Dart moderno) o dejar el constraint en 3.0 y no cubrir el tema.

### 5) Sin dependencias nuevas
- **Decisión:** JSON con `dart:convert` escrito a mano; dobles de prueba con clases fake/stub/spy propias; concurrencia con `dart:isolate`.
- **Rationale:** cumple la restricción del usuario y mantiene el repo ligero y reproducible; además, implementar `fromJson`/`toJson` y los dobles a mano es parte del objetivo pedagógico.
- **Alternativas:** `json_serializable`/`freezed`/`mocktail` (más realismo, más configuración y deps), descartadas por decisión explícita.

### 6) Estrategia de tests deterministas
- **Decisión:** tests de comportamiento con `package:test`; para streams usar `Stream.fromIterable`/`StreamController` y evitar aserciones sensibles a tiempos; el debounce se demuestra solo en el ejemplo. Para isolates usar cargas pequeñas y `Isolate.run` con timeout. Usar `expectLater`/`completion`/`emitsInOrder` para async.
- **Rationale:** evita flakiness y mantiene `dart test` rápido.
- **Alternativas:** `fake_async` (dependencia nueva) o esperas reales largas (lentitud/flakiness).

### 7) Enfoque del delta de specs
- **Decisión:** usar `## ADDED Requirements` en `learning-modules` y `practice-workspace`; no reescribir requisitos existentes.
- **Rationale:** el comportamiento previo se preserva; la verificación automática se declara como adicional/opcional, coherente con el requisito existente de independencia respecto a la app interactiva y a la validación automática.
- **Alternativas:** `MODIFIED` sobre el requisito de independencia (riesgo de perder matices al archivar) o una capability nueva (duplicaría responsabilidades existentes).

## Risks / Trade-offs

- [Tests de isolates lentos o variables] → cargas pequeñas, `Isolate.run` y timeouts; no medir tiempos exactos.
- [Timing en streams avanzados] → no testear debounce; testear secuencias deterministas y propagación de errores.
- [Extension types no admiten `is`/`as` en runtime] → documentarlo como límite del tema y testear comportamiento estático/validaciones.
- [Subir el mínimo de SDK excluye Dart <3.3] → documentar en README; no hay consumidores externos y el SDK local es 3.14.
- [Serialización manual más verbosa] → mantener modelos pequeños y un caso polimórfico acotado.
- [Mayor superficie de mantenimiento (8 módulos + tests)] → plantilla consistente y cobertura acotada por tema; verificación con `dart analyze` + `dart test`.

## Migration Plan

1. Actualizar `pubspec.yaml` (`environment.sdk: ^3.3.0`) y ejecutar `dart pub get`.
2. Crear `lib/practicas/solucion_14_*.dart` a `solucion_21_*.dart` con las APIs del punto 3.
3. Crear `test/practicas/reto_14_*_test.dart` a `reto_21_*_test.dart` y ponerlos en verde.
4. Crear `modules/14-*` a `modules/21-*` (`README.md` + `ejemplo.dart`) y `practicas/14-*` a `practicas/21-*` (`reto.md` + `solucion.dart`).
5. Actualizar `README.md` (estructura, ruta 14-21, comandos).
6. Verificar `dart analyze`, `dart test` y smoke runs de ejemplos/soluciones.
7. Rollback: eliminar los directorios/archivos nuevos y revertir `pubspec.yaml`/`README.md`; 01-13 no se tocan.

## Open Questions

Ninguna que bloquee la planificación. La ubicación exacta de nombres de archivo en `lib/`/`test/` se fija al implementar siguiendo la convención del punto 2.
