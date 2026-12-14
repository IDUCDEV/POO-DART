# Tasks

## 1. Proyecto 07 — Servicio de suscripciones (DI y puertos)

- [x] 1.1 Crear `lib/proyectos/suscripciones.dart` con puertos, dominio, caso de uso `ServicioSuscripciones`, adaptadores en memoria y `ContenedorSuscripciones`; verificar con `dart analyze lib/proyectos/suscripciones.dart`.
- [x] 1.2 Crear `test/proyectos/proyecto_07_suscripciones_test.dart` cubriendo alta, pago rechazado, renovación, cancelación, vencidas y sustitución de adaptadores; verificar con `dart test test/proyectos/proyecto_07_suscripciones_test.dart`.
- [x] 1.3 Crear `proyectos/07-servicio-suscripciones/enunciado.md` con requisitos, reglas, Mermaid de puertos/adaptadores y criterios de aceptación.
- [x] 1.4 Crear `proyectos/07-servicio-suscripciones/rubrica.md` con pesos que sumen 100.
- [x] 1.5 Crear `proyectos/07-servicio-suscripciones/starter/suscripciones.dart` con la API y TODOs, limpio con `dart analyze`.
- [x] 1.6 Crear `proyectos/07-servicio-suscripciones/starter/verificar_starter.dart` y comprobar `exitCode 1` sin resolver; calibrar `exitCode 0` con una implementación temporal y restaurar el stub.
- [x] 1.7 Crear `proyectos/07-servicio-suscripciones/solucion/suscripciones.dart` y verificar con `dart run` que intercambia adaptadores.

## 2. Proyecto 08 — Motor de tarifas de envío (Result y patrones)

- [x] 2.1 Crear `lib/proyectos/tarifas.dart` con `Result`, `Fallo`, smart constructors, especificaciones, decoradores y `CalculadoraTarifa`; verificar con `dart analyze`.
- [x] 2.2 Crear `test/proyectos/proyecto_08_tarifas_test.dart` cubriendo `Result`, invariantes, combinadores de especificación, decoradores y errores como valores; verificar con `dart test`.
- [x] 2.3 Crear `proyectos/08-motor-tarifas-envio/enunciado.md` con requisitos, reglas, Mermaid de composición y criterios.
- [x] 2.4 Crear `proyectos/08-motor-tarifas-envio/rubrica.md` con pesos que sumen 100.
- [x] 2.5 Crear `proyectos/08-motor-tarifas-envio/starter/tarifas.dart` con TODOs y limpio con `dart analyze`.
- [x] 2.6 Crear `proyectos/08-motor-tarifas-envio/starter/verificar_starter.dart` y comprobar rojo/verde calibrado.
- [x] 2.7 Crear `proyectos/08-motor-tarifas-envio/solucion/tarifas.dart` y verificar con `dart run`.

## 3. Proyecto 09 — Rescate de código legacy (refactor con contrato)

- [x] 3.1 Crear `lib/proyectos/rescate_legacy.dart` con el contrato y la implementación refactorizada de referencia; verificar con `dart analyze`.
- [x] 3.2 Crear `proyectos/09-rescate-codigo-legacy/starter/legacy.dart` funcional con smells marcados `// SMELL:` y limpio con `dart analyze`.
- [x] 3.3 Crear `test/proyectos/proyecto_09_rescate_test.dart` con una función de contrato ejecutada contra legacy y referencia; verificar que ambos pasan sin duplicar casos.
- [x] 3.4 Crear `proyectos/09-rescate-codigo-legacy/enunciado.md` con el contrato, las reglas, los smells y el objetivo de refactor.
- [x] 3.5 Crear `proyectos/09-rescate-codigo-legacy/rubrica.md` con pesos que sumen 100 y criterios de comportamiento preservado.
- [x] 3.6 Crear `proyectos/09-rescate-codigo-legacy/solucion/legacy.dart` como demo del refactor y verificar con `dart run`.

## 4. Proyecto 10 — Capstone de arquitectura

- [x] 4.1 Crear el dominio en `lib/proyectos/capstone_arquitectura/domain/` y el barrel `lib/proyectos/capstone_arquitectura.dart`; verificar que el dominio no importa `dart:io`, `dart:convert` ni capas externas.
- [x] 4.2 Crear la aplicación en `.../application/` (puertos y `ServicioGastos`) y la infraestructura en `.../infrastructure/` (JSON, reloj, notificador) con composition root.
- [x] 4.3 Crear `test/proyectos/proyecto_10_capstone_arquitectura_test.dart` con casos de uso y fitness test de imports del dominio; verificar con `dart test`.
- [x] 4.4 Crear `proyectos/10-capstone-arquitectura/enunciado.md` con capas, ADR, Mermaid y criterios.
- [x] 4.5 Crear `proyectos/10-capstone-arquitectura/rubrica.md` con pesos que sumen 100 y evaluación de fronteras.
- [x] 4.6 Crear `proyectos/10-capstone-arquitectura/starter/{domain.dart,application.dart,infrastructure.dart}` con TODOs de aplicación/adaptadores y limpio con `dart analyze`.
- [x] 4.7 Crear `proyectos/10-capstone-arquitectura/starter/verificar_starter.dart` y comprobar rojo/verde calibrado.
- [x] 4.8 Crear `proyectos/10-capstone-arquitectura/solucion/capstone.dart` y verificar con `dart run`.

## 5. Documentación y verificación final

- [x] 5.1 Crear `docs/PROYECTOS-EXTENDIDOS.md` con el índice 07-10, prerrequisitos, comandos y relación con los módulos 22-25.
- [x] 5.2 Ejecutar `dart analyze` y `dart test` completos y confirmar que no hay issues ni tests rojos.
- [x] 5.3 Ejecutar las demos de 07-10 y los verificadores de 07, 08 y 10; documentar salidas esperadas.
- [x] 5.4 Revisar `git status --short` y confirmar que ningún archivo de 01-06, `lib/proyectos/` existente, `test/proyectos/` existente ni `README.md` fue modificado.
- [x] 5.5 Validar el cambio con `openspec validate add-architecture-applied-projects-07-10 --strict`.
