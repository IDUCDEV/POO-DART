# Tasks

## 1. Preparación y compatibilidad de SDK

- [x] 1.1 Actualizar `pubspec.yaml` con `environment.sdk: ^3.3.0` (sin nuevas dependencias) y verificar con `dart pub get` que la resolución termina correctamente.
- [x] 1.2 Confirmar la línea base antes de tocar contenido: ejecutar `dart analyze` y `dart test` en la raíz y verificar que 01-13 está en verde.
- [x] 1.3 Actualizar `README.md` con la estructura 14-21, la ruta de aprendizaje avanzada y los comandos de verificación; verificar que los comandos documentados existen y funcionan (`dart run modules/13-async-streams/ejemplo.dart`, `dart test`).

## 2. Módulos y prácticas 14-15 (value objects y operadores) con tests

- [x] 2.1 Implementar `modules/14-igualdad-inmutabilidad-value-objects/` (`README.md` + `ejemplo.dart`) y `practicas/14-igualdad-inmutabilidad-value-objects/` (`reto.md` + `solucion.dart`); verificar con `dart run modules/14-igualdad-inmutabilidad-value-objects/ejemplo.dart` y `dart run practicas/14-igualdad-inmutabilidad-value-objects/solucion.dart`.
- [x] 2.2 Agregar `lib/practicas/solucion_14_igualdad_inmutabilidad.dart` (API `Dinero`/`Direccion`) y `test/practicas/reto_14_igualdad_inmutabilidad_test.dart`; verificar con `dart test test/practicas/reto_14_igualdad_inmutabilidad_test.dart` y `dart analyze`.
- [x] 2.3 Implementar `modules/15-operadores-y-clases-callable/` y `practicas/15-operadores-y-clases-callable/`; verificar con `dart run` del ejemplo y de la solución.
- [x] 2.4 Agregar `lib/practicas/solucion_15_operadores_callable.dart` (API `Fraccion` con operadores y `call()`) y su test; verificar con `dart test` del reto 15 y `dart analyze`.

## 3. Módulos y prácticas 16-17 (genéricos y streams) con tests

- [x] 3.1 Implementar `modules/16-genericos-avanzados/` y `practicas/16-genericos-avanzados/`; verificar con `dart run` del ejemplo y de la solución.
- [x] 3.2 Agregar `lib/practicas/solucion_16_genericos_avanzados.dart` (API `Repositorio<T extends Entidad>`, `Resultado<T>`, `agruparPor<T, K>`) y su test; verificar con `dart test` del reto 16 y `dart analyze`.
- [x] 3.3 Implementar `modules/17-streams-avanzados/` y `practicas/17-streams-avanzados/`; verificar con `dart run` del ejemplo y de la solución.
- [x] 3.4 Agregar `lib/practicas/solucion_17_streams_avanzados.dart` (API `Buscador`, `cargarTodo`) y su test determinista (sin debounce sensible a tiempos); verificar con `dart test` del reto 17 y `dart analyze`.

## 4. Módulos y prácticas 18-19 (isolates y serialización) con tests

- [x] 4.1 Implementar `modules/18-isolates-concurrencia/` y `practicas/18-isolates-concurrencia/`; verificar con `dart run` del ejemplo y de la solución.
- [x] 4.2 Agregar `lib/practicas/solucion_18_isolates_concurrencia.dart` (API `contarPrimos` con `Isolate.run` y `procesarEnIsolate` con `SendPort`/`ReceivePort`) y su test con cargas pequeñas; verificar con `dart test` del reto 18 y `dart analyze`.
- [x] 4.3 Implementar `modules/19-serializacion-json/` y `practicas/19-serializacion-json/`; verificar con `dart run` del ejemplo y de la solución.
- [x] 4.4 Agregar `lib/practicas/solucion_19_serializacion_json.dart` (API `Evento` sealed con `InicioSesion`/`Compra` y `toJson`/`fromJson`) y su test de round-trip, polimorfismo y JSON inválido; verificar con `dart test` del reto 19 y `dart analyze`.

## 5. Módulos y prácticas 20-21 (testing y extension types) con tests

- [x] 5.1 Implementar `modules/20-testing-y-dobles-de-prueba/` y `practicas/20-testing-y-dobles-de-prueba/`; verificar con `dart run` del ejemplo y de la solución.
- [x] 5.2 Agregar `lib/practicas/solucion_20_testing.dart` (API `ServicioCarrito` + interfaz `RepositorioProductos`) y su test con fake manual (group/setUp/tearDown, matchers, `throwsA`); verificar con `dart test` del reto 20 y `dart analyze`.
- [x] 5.3 Implementar `modules/21-extension-types-seguridad-tipos/` y `practicas/21-extension-types-seguridad-tipos/`; verificar con `dart run` del ejemplo y de la solución.
- [x] 5.4 Agregar `lib/practicas/solucion_21_extension_types.dart` (API `UserId`/`Email` con factories validadoras) y su test; verificar que compila con SDK `^3.3.0`, y con `dart test` del reto 21 y `dart analyze`.

## 6. Verificación de integración

- [x] 6.1 Ejecutar `dart analyze` y `dart test` en la raíz y verificar que toda la suite (01-21) pasa; confirmar que `pubspec.yaml` no incorpora dependencias de runtime y que 01-13 conserva su contenido.
- [x] 6.2 Hacer smoke run de los ejemplos y soluciones 14-21 (`dart run ...`) y verificar que todos terminan sin errores y que la estructura/convención coincide con `design.md`.

## Workflow follow-up

- Archivar el cambio tras la revisión cuando la implementación y la verificación estén completas.
- Verificar el resultado archivado y la sincronización de los specs principales.
