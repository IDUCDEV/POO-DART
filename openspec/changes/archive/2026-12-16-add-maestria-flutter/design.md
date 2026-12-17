# Design

## Context

El `pubspec.yaml` raíz es Dart puro (`sdk: ^3.3.0`) y las specs existentes prohíben dependencias de runtime. El entorno local dispone de Flutter SDK, pero la ruta principal debe seguir funcionando con solo Dart SDK. Los cambios `maestria-deteccion` y `maestria-ambiguedad` ya establecieron pistas escalonadas, referencia aislada y verificadores con código de salida.

La documentación oficial de Flutter confirma que los tests de widget se escriben con `testWidgets`, se carga el árbol con `pumpWidget` y se comprueban resultados con `find.text` y `findsOneWidget`; el SDK se declara con `sdk: flutter` en el `pubspec.yaml`. Ver proposal.md para la motivación.

## Goals / Non-Goals

**Goals:**

- Demostrar que un estado sellado y un `Result` de dominio se convierten en estados de UI exhaustivos.
- Mantener la frontera dominio/interfaz sustituyendo el repositorio en los tests.
- Añadir Flutter sin convertirlo en prerrequisito de la ruta Dart.

**Non-Goals:**

- Crear una app completa con navegación, persistencia, red ni temas.
- Añadir paquetes de terceros (state management, networking, serialización).
- Modificar los proyectos aplicados ni reutilizar sus implementaciones como dependencia del paquete anidado.
- Sustituir el informe de progreso Dart por una versión Flutter.

## Decisions

### 1. Paquete anidado y exclusión del análisis raíz

`maestria/flutter/` tiene `pubspec.yaml`, `pubspec.lock`, `lib/`, `test/` y `hidden/` propios. El `analysis_options.yaml` raíz excluye `maestria/flutter/**` para que `dart analyze` no intente resolver `dart:ui` ni `package:flutter` con el `package_config.json` raíz. Se descartó añadir Flutter al `pubspec.yaml` raíz: rompería la restricción de solo SDK Dart y obligaría a instalar Flutter a todo el repositorio. Se descartó un repositorio hermano: separaría el ejercicio de la matriz y del informe de progreso.

### 2. Un widget, tres estados, un repositorio

El ejercicio se reduce a una pantalla que recibe un repositorio inyectado y produce exactamente un resultado visual para cada estado sellado: cargando, datos o error. El error se construye a partir del fallo del dominio, conservando su mensaje. Se descartó añadir varios widgets o una máquina de estados compleja: el objetivo es la transferencia del patrón, no la amplitud de UI.

### 3. Comprobaciones ocultas ejecutadas con `flutter test`

`maestria/flutter/test/` contiene solo una prueba de humo visible. Las comprobaciones de los tres estados viven en `maestria/flutter/hidden/` y `verificar.dart` las ejecuta con `flutter test hidden/`, interpretando el código de salida. Se descartó poner las comprobaciones solo en `test/`: el modelo acordado es ciego con pistas. Se descartó un arnés propio fuera de `flutter test`: los tests de widget necesitan el entorno de `flutter_test`.

### 4. Referencia aislada y pistas compartidas

La implementación de referencia vive en `maestria/_referencia/flutter/` y no se importa desde el paquete de entrega. El verificador no lee esa ruta. Las tres pistas siguen la convención de los ejes anteriores: la tercera puede acercarse a las decisiones clave pero no contiene el código completo.

### 5. CI en dos jobs

El job Dart existente conserva formato, análisis y tests sin cambios. Un segundo job instala Flutter SDK y ejecuta `flutter pub get`, `flutter analyze` y `flutter test` con `maestria/flutter/` como directorio de trabajo. Se descartó un único job con ambos SDK: mezclaría entornos y haría depender la verificación Dart de Flutter.

## Risks / Trade-offs

- [La exclusión del análisis raíz puede ocultar errores del paquete anidado] → El job Flutter ejecuta `flutter analyze`; la exclusión solo afecta al análisis del paquete raíz.
- [El alumno puede leer `hidden/` y ver las expectativas] → Es el mismo riesgo residual ya aceptado en los casos de detección; las comprobaciones son comportamentales y no contienen el parche.
- [Versiones nuevas de Flutter pueden cambiar la salida de los tests] → Se usa el SDK estable y se documenta el comando canónico `flutter test`; se revisará al actualizar el entorno.
- [El `pubspec.lock` anidado puede generar ruido en el repositorio] → Se versiona como parte del paquete anidado para que la resolución sea reproducible; `.dart_tool/` ya está ignorado.

## Migration Plan

No hay migración de datos. Se agregan archivos nuevos, se excluye una ruta del análisis raíz y se añade un job de CI. Para revertir, basta con eliminar `maestria/flutter/`, la entrada de exclusión y el job nuevo; el paquete raíz no cambia.

## Open Questions

Ninguna que cambie los artefactos o las tareas. El dominio concreto del ejercicio se elige durante la implementación entre los ya usados en los proyectos, con la única restricción de que el repositorio pueda devolver datos o un fallo determinista.
