# Proposal

## Why

Las prácticas actuales premian producir código que pasa un contrato, pero casi nunca exigen leer código ajeno y decidir qué está mal. El único ejercicio de ese tipo es el proyecto 09. Sin práctica de detección, el estudiante puede repetir sus propios supuestos y confundir "compila" con "está bien diseñado".

## What Changes

- Publicar un catálogo inicial de 6 a 8 casos de detección con defectos deliberados inspirados en los módulos 14, 16, 17, 24, 09 y 10: igualdad sin `hashCode`, `covariant` que rompe LSP, `DateTime.now()` oculto en dominio, suscripción de stream sin cancelar, `copyWith` superficial, constructor que salta validación, dependencia de infraestructura en dominio y fallo de null safety.
- Dar a cada caso un `caso.dart` para analizar, un `respuesta.md` donde el estudiante declara identificadores de defecto, línea, principio violado, consecuencia y parche propuesto, y un `parche.dart` editable con el código corregido.
- Añadir pistas escalonadas en `maestria/deteccion/pistas/`, consultables una a una y registradas en la respuesta.
- Añadir un verificador por caso que ejecute pruebas ocultas contra `parche.dart` y valide los identificadores declarados, sin revelar la solución.
- Guardar las soluciones de referencia en `maestria/_referencia/`, fuera del alcance del verificador y del informe de progreso.
- Registrar los casos en `maestria/evidencia.json` y en la matriz `maestria/COMPETENCIAS.md`, y documentarlos en `docs/MAESTRIA.md`.
- Mantener intactos módulos, prácticas, proyectos, `lib/`, `test/`, `pubspec.yaml` y la suite base.

## Capabilities

### New Capabilities

- `maestria-deteccion`: define la práctica de lectura crítica de código, el formato de respuesta, las pistas escalonadas y la verificación ciega de los defectos detectados.

### Modified Capabilities

- Ninguna. Los casos nuevos se registran en los archivos del tier de maestría, pero no cambian los requisitos de `maestria-competencias` ni de las specs de las rutas 01-25 y 01-10.

## Impact

- Directorios nuevos: `maestria/deteccion/casos/`, `maestria/deteccion/pistas/` y `maestria/_referencia/`.
- Archivos existentes del tier de maestría que se amplían: `maestria/evidencia.json`, `maestria/COMPETENCIAS.md` y `docs/MAESTRIA.md`.
- Sin dependencias nuevas: casos, parches y verificadores usan solo la SDK de Dart y, como máximo, `package:test` ya declarado.
- Sin cambios en `dart test` de la raíz: los verificadores se ejecutan de forma manual o desde `maestria/progreso.dart`.
