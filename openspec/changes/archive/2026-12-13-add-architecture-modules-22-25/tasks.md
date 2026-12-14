# Tasks

## 1. Tooling y documentación base

- [x] 1.1 Crear `.gitignore` con `.dart_tool/`, `build/` y `coverage/`, y verificar con `git status --short` que no se desversiona ni modifica ningún archivo existente.
- [x] 1.2 Crear `.github/workflows/ci.yml` con `dart-lang/setup-dart`, `dart pub get`, `dart analyze`, `dart test` y chequeo de formato limitado a las rutas nuevas; verificar que los mismos comandos pasan en local con `dart analyze && dart test`.
- [x] 1.3 Crear `docs/RUTA-EXTENDIDA.md` con el índice 22-25, prerrequisitos, comandos y enlace a proyectos aplicados, y verificar que los comandos documentados existen y se ejecutan desde la raíz.

## 2. Módulo y práctica 22 — Inyección de dependencias y composición

- [x] 2.1 Crear `modules/22-inyeccion-dependencias-composicion/README.md` (objetivo, conceptos, diagrama Mermaid, cuándo no usarlo, errores comunes y autoevaluación) y verificar que contiene las seis secciones.
- [x] 2.2 Crear `modules/22-inyeccion-dependencias-composicion/ejemplo.dart` y verificar con `dart run modules/22-inyeccion-dependencias-composicion/ejemplo.dart` que intercambia colaboradores reales por fakes.
- [x] 2.3 Crear `lib/practicas/solucion_22_di_composicion.dart` y `test/practicas/reto_22_di_composicion_test.dart`, y verificar con `dart test test/practicas/reto_22_di_composicion_test.dart`.
- [x] 2.4 Crear `practicas/22-inyeccion-dependencias-composicion/reto.md` y `solucion.dart`, y verificar con `dart run practicas/22-inyeccion-dependencias-composicion/solucion.dart`.
- [x] 2.5 Crear `practicas/22-inyeccion-dependencias-composicion/entrega.dart` (stub que compila) y `verificar_entrega.dart`, y verificar que el stub produce `exitCode 1` con el criterio pendiente; calibrar el `exitCode 0` implementando temporalmente la entrega y restaurando el stub.

## 3. Módulo y práctica 23 — Arquitectura por capas, puertos y adaptadores

- [x] 3.1 Crear `modules/23-arquitectura-capas-puertos-adaptadores/README.md` con las seis secciones y un diagrama dominio/aplicación/infraestructura.
- [x] 3.2 Crear `modules/23-arquitectura-capas-puertos-adaptadores/ejemplo.dart` y verificar con `dart run modules/23-arquitectura-capas-puertos-adaptadores/ejemplo.dart` que el caso de uso depende de un puerto y no del adaptador.
- [x] 3.3 Crear `lib/practicas/solucion_23_arquitectura_puertos.dart` y `test/practicas/reto_23_arquitectura_puertos_test.dart`, y verificar con `dart test test/practicas/reto_23_arquitectura_puertos_test.dart`.
- [x] 3.4 Crear `practicas/23-arquitectura-capas-puertos-adaptadores/reto.md` y `solucion.dart`, y verificar con `dart run practicas/23-arquitectura-capas-puertos-adaptadores/solucion.dart`.
- [x] 3.5 Crear `practicas/23-arquitectura-capas-puertos-adaptadores/entrega.dart` y `verificar_entrega.dart`, y verificar el fallo del stub y el pase con una implementación temporal.

## 4. Módulo y práctica 24 — Errores como valores e invariantes

- [x] 4.1 Crear `modules/24-errores-como-valores-invariantes/README.md` con las seis secciones y un diagrama de flujo de parseo y fallos.
- [x] 4.2 Crear `modules/24-errores-como-valores-invariantes/ejemplo.dart` y verificar con `dart run modules/24-errores-como-valores-invariantes/ejemplo.dart` que usa `switch` exhaustivo sobre un `Result` sellado y un smart constructor.
- [x] 4.3 Crear `lib/practicas/solucion_24_errores_invariantes.dart` y `test/practicas/reto_24_errores_invariantes_test.dart`, y verificar con `dart test test/practicas/reto_24_errores_invariantes_test.dart`.
- [x] 4.4 Crear `practicas/24-errores-como-valores-invariantes/reto.md` y `solucion.dart`, y verificar con `dart run practicas/24-errores-como-valores-invariantes/solucion.dart`.
- [x] 4.5 Crear `practicas/24-errores-como-valores-invariantes/entrega.dart` y `verificar_entrega.dart`, y verificar el fallo del stub y el pase con una implementación temporal.

## 5. Módulo y práctica 25 — Patrones estructurales y de comportamiento

- [x] 5.1 Crear `modules/25-patrones-estructurales-comportamiento/README.md` con las seis secciones, diagrama y tabla de cuándo no aplicar cada patrón.
- [x] 5.2 Crear `modules/25-patrones-estructurales-comportamiento/ejemplo.dart` y verificar con `dart run modules/25-patrones-estructurales-comportamiento/ejemplo.dart` que combina builder, decorator, adapter y command/undo.
- [x] 5.3 Crear `lib/practicas/solucion_25_patrones_estructurales.dart` y `test/practicas/reto_25_patrones_estructurales_test.dart`, y verificar con `dart test test/practicas/reto_25_patrones_estructurales_test.dart`.
- [x] 5.4 Crear `practicas/25-patrones-estructurales-comportamiento/reto.md` y `solucion.dart`, y verificar con `dart run practicas/25-patrones-estructurales-comportamiento/solucion.dart`.
- [x] 5.5 Crear `practicas/25-patrones-estructurales-comportamiento/entrega.dart` y `verificar_entrega.dart`, y verificar el fallo del stub y el pase con una implementación temporal.

## 6. Integración y no regresión

- [x] 6.1 Ejecutar `dart analyze` y `dart test` en la raíz, y verificar que no hay issues y que la suite existente sigue pasando junto con los tests 22-25.
- [x] 6.2 Ejecutar los cuatro `verificar_entrega.dart` con los stubs y verificar que cada uno termina con código de salida distinto de cero e indica el criterio pendiente.
- [x] 6.3 Ejecutar los ejemplos y soluciones 22-25 con `dart run` y verificar que los ocho comandos terminan correctamente.
- [x] 6.4 Revisar `git status --short` y `git diff --stat` para confirmar que solo hay archivos nuevos y que ningún archivo de 01-21, `lib/`, `test/`, `README.md` ni `pubspec.yaml` aparece modificado o eliminado.
- [x] 6.5 Ejecutar `openspec validate "add-architecture-modules-22-25" --strict` y verificar que el cambio valida sin errores.

## Workflow follow-up

- Archivar el cambio una vez revisado e implementado, y comprobar que las specs nuevas quedan en `openspec/specs/`.
- Abrir un cambio futuro si se decide formatear el repositorio completo y desversionar `.dart_tool/`.
