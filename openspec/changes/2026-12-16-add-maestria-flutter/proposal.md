# Proposal

## Why

El repositorio enseña POO y Dart con libraries y scripts, pero el objetivo de estudio es Flutter. Sin un puente explícito, el estudiante tiene que adivinar cómo se convierten un `Result`, un estado `sealed` y un repositorio inyectado en algo que un widget muestre y un test verifique.

## What Changes

- Crear un paquete Flutter aislado en `maestria/flutter/` con su propio `pubspec.yaml` que declara el SDK de Flutter, sin añadir dependencias de terceros ni modificar el `pubspec.yaml` raíz.
- Implementar una pantalla con tres estados observables —cargando, datos y error— donde el estado se modele con un tipo `sealed` y el error provenga de un `Result` del dominio compartido con los ejes anteriores.
- Inyectar el repositorio en el widget o en su controlador para que la UI no dependa de infraestructura, y comprobarlo con tests de widget.
- Publicar tres pistas escalonadas y una implementación de referencia en `maestria/_referencia/flutter/`, con un verificador que ejecuta comprobaciones de widget no incluidas en el enunciado.
- Excluir `maestria/flutter/**` del análisis del paquete raíz para que `dart analyze` siga funcionando con el `pubspec.yaml` Dart puro.
- Añadir un segundo job de CI con SDK de Flutter que ejecute `flutter analyze` y `flutter test` dentro del paquete anidado, dejando el job Dart actual intacto.
- Registrar los ejercicios como evidencia del nivel de transferencia en `maestria/evidencia.json` y `maestria/COMPETENCIAS.md`, y documentarlos en `docs/MAESTRIA.md`.
- Mantener intactos módulos, prácticas, proyectos, `lib/`, `test/`, el `pubspec.yaml` raíz y la suite base.

## Capabilities

### New Capabilities

- `maestria-flutter`: define la transferencia de decisiones de POO y Dart a widgets de Flutter, con estados exhaustivos, dependencias inyectadas y verificación mediante tests de widget.

### Modified Capabilities

- Ninguna. Los requisitos de `maestria-competencias`, `maestria-deteccion`, `maestria-ambiguedad` y de las rutas 01-25 y 01-10 no cambian.

## Impact

- Directorio nuevo `maestria/flutter/` con `pubspec.yaml`, `lib/`, `test/`, `hidden/` y `verificar.dart`.
- Archivos existentes que se amplían: `analysis_options.yaml` (exclusión del paquete anidado), `.github/workflows/ci.yml` (segundo job), `maestria/evidencia.json`, `maestria/COMPETENCIAS.md` y `docs/MAESTRIA.md`.
- Requisito de entorno: Flutter SDK disponible en `PATH` solo para este paquete y para el job nuevo de CI; la ruta Dart principal sigue requiriendo únicamente Dart SDK.
- `dart test` en la raíz no descubre los tests de `maestria/flutter/test/`; se ejecutan con `flutter test` desde el paquete anidado.
