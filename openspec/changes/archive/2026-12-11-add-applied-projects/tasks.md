# Tasks

## 1. Preparación del tier aplicado

- [x] 1.1 Crear la estructura `proyectos/`, `lib/proyectos/` y `test/proyectos/` y actualizar `README.md` con el tier aplicado (orden recomendado, estructura y comandos); verificar que `dart analyze` sigue limpio.
- [x] 1.2 Confirmar la línea base: ejecutar `dart analyze` y `dart test` y verificar que la suite 01-21 está en verde antes de agregar proyectos.

## 2. Proyecto 01 - Sistema de biblioteca

- [x] 2.1 Implementar `lib/proyectos/biblioteca.dart` (value objects, `EstadoPrestamo` sealed, reglas, repositorios en memoria, `MultaPolicy`, `Reloj` inyectable) y `test/proyectos/proyecto_01_biblioteca_test.dart`; verificar con `dart test test/proyectos/proyecto_01_biblioteca_test.dart` y `dart analyze`.
- [x] 2.2 Crear `proyectos/01-sistema-biblioteca/enunciado.md` y `rubrica.md` con requisitos, criterios de aceptación y diagramas Mermaid (clases, estados y secuencia), además de `starter/biblioteca.dart` y `solucion/biblioteca.dart`; verificar con `dart run proyectos/01-sistema-biblioteca/solucion/biblioteca.dart`.

## 3. Proyecto 02 - Checkout e-commerce

- [x] 3.1 Implementar `lib/proyectos/checkout.dart` (`Dinero`, `Producto`, descuentos por estrategia, eventos/pedido sealed con JSON, checkout con `Stream`) y `test/proyectos/proyecto_02_checkout_test.dart`; verificar con `dart test test/proyectos/proyecto_02_checkout_test.dart` y `dart analyze`.
- [x] 3.2 Crear `proyectos/02-checkout-ecommerce/enunciado.md` y `rubrica.md` con requisitos, criterios de aceptación y diagramas Mermaid, además de `starter/checkout.dart` y `solucion/checkout.dart`; verificar con `dart run proyectos/02-checkout-ecommerce/solucion/checkout.dart`.

## 4. Proyecto 03 - Kanban reactivo

- [x] 4.1 Implementar `lib/proyectos/kanban.dart` (tablero, command pattern con undo/redo, `StreamController.broadcast`, observer y persistencia JSON) y `test/proyectos/proyecto_03_kanban_test.dart`; verificar con `dart test test/proyectos/proyecto_03_kanban_test.dart` y `dart analyze`.
- [x] 4.2 Crear `proyectos/03-kanban-reactivo/enunciado.md` y `rubrica.md` con requisitos, criterios de aceptación y diagramas Mermaid, además de `starter/kanban.dart` y `solucion/kanban.dart`; verificar con `dart run proyectos/03-kanban-reactivo/solucion/kanban.dart`.

## 5. Proyecto 04 - Motor de reservas

- [x] 5.1 Implementar `lib/proyectos/reservas.dart` (`RangoFechas` con solapamiento, `Reserva`, política de precios, idempotencia y cancelación) y `test/proyectos/proyecto_04_reservas_test.dart`; verificar con `dart test test/proyectos/proyecto_04_reservas_test.dart` y `dart analyze`.
- [x] 5.2 Crear `proyectos/04-motor-reservas/enunciado.md` y `rubrica.md` con requisitos, criterios de aceptación y diagramas Mermaid, además de `starter/reservas.dart` y `solucion/reservas.dart`; verificar con `dart run proyectos/04-motor-reservas/solucion/reservas.dart`.

## 6. Proyecto 05 - Procesador de pedidos concurrente

- [x] 6.1 Implementar `lib/proyectos/procesador_pedidos.dart` (cola con backpressure, cálculo en isolates y `Reporte` agregado) y `test/proyectos/proyecto_05_procesador_pedidos_test.dart` con cargas pequeñas; verificar con `dart test test/proyectos/proyecto_05_procesador_pedidos_test.dart` y `dart analyze`.
- [x] 6.2 Crear `proyectos/05-procesador-pedidos/enunciado.md` y `rubrica.md` con requisitos, criterios de aceptación y diagramas Mermaid, además de `starter/procesador_pedidos.dart` y `solucion/procesador_pedidos.dart`; verificar con `dart run proyectos/05-procesador-pedidos/solucion/procesador_pedidos.dart`.

## 7. Proyecto 06 - Capstone guiado

- [x] 7.1 Implementar `lib/proyectos/capstone.dart` (dominio bancario de referencia: cuentas, transacciones, comisiones y errores de dominio) y `test/proyectos/proyecto_06_capstone_test.dart`; verificar con `dart test test/proyectos/proyecto_06_capstone_test.dart` y `dart analyze`.
- [x] 7.2 Crear `proyectos/06-capstone-guiado/enunciado.md` y `rubrica.md` con opciones de dominio, casos de uso, mini-ADR, diagramas Mermaid, además de `starter/capstone.dart` y `solucion/capstone.dart`; verificar con `dart run proyectos/06-capstone-guiado/solucion/capstone.dart`.

## 8. Verificación de integración

- [x] 8.1 Ejecutar `dart analyze` y `dart test` en la raíz y verificar que toda la suite (01-21 + 6 proyectos) pasa; confirmar que `pubspec.yaml` no incorpora dependencias de runtime y que 01-21 conserva su contenido.
- [x] 8.2 Hacer smoke run de las 6 soluciones de proyecto (`dart run ...`) y verificar que terminan sin errores y que la estructura/convención coincide con `design.md`.

## Workflow follow-up

- Archivar el cambio tras la revisión cuando la implementación y la verificación estén completas.
- Verificar el resultado archivado y la sincronización de los specs principales.
