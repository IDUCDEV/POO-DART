# Tasks

## 1. Paquete anidado y aislamiento

- [ ] 1.1 Crear `maestria/flutter/pubspec.yaml` con `sdk: flutter`, `lib/`, `test/`, `hidden/` y `analysis_options.yaml` propios, sin paquetes de terceros; verificar que `flutter pub get` dentro del directorio genera `pubspec.lock` sin modificar el `pubspec.yaml` ni el `pubspec.lock` raíz.
- [ ] 1.2 Añadir la exclusión de `maestria/flutter/**` al `analysis_options.yaml` raíz sin tocar sus reglas de lint; verificar que `dart analyze` y `dart test` desde la raíz terminan sin errores y que `dart test` no ejecuta tests del paquete anidado.
- [ ] 1.3 Crear una prueba de humo visible en `maestria/flutter/test/` que construya un widget trivial; verificar que `flutter test` desde `maestria/flutter/` pasa.

## 2. Dominio y estados

- [ ] 2.1 Definir el resultado de dominio y un repositorio determinista con un caso de datos y otro de fallo con mensaje concreto; verificar que el repositorio se puede sustituir por una implementación de prueba sin cambiar el código de la pantalla.
- [ ] 2.2 Definir el estado de pantalla sellado con cargando, datos y error, y una transición exhaustiva desde el resultado del repositorio; verificar que el estado de error conserva el mensaje del fallo y que no se lanza una excepción hacia el árbol de widgets.
- [ ] 2.3 Crear `entrega.dart` como punto editable del estudiante con los puntos sin resolver; verificar que el archivo compila con `flutter analyze` y que la entrega sin resolver falla en el verificador.

## 3. Pantalla, pistas y referencia

- [ ] 3.1 Implementar la pantalla de referencia que recibe el repositorio, muestra un indicador de carga, los datos o el mensaje de error según el estado, sin importar `dart:io`, `dart:convert` ni adaptadores de persistencia; verificar con `grep` que la frontera de imports se cumple y con `flutter test` que los tres estados son observables.
- [ ] 3.2 Redactar tres pistas escalonadas sin el código completo y guardar la implementación de referencia en `maestria/_referencia/flutter/`; verificar que ningún archivo de `maestria/flutter/lib/`, `test/`, `hidden/` ni el verificador importa esa ruta.
- [ ] 3.3 Comprobar los tres estados con `testWidgets`, `pumpWidget`, `find.text` y `findsOneWidget` dentro de `hidden/`; verificar que `flutter test hidden/` pasa con la referencia y falla con la entrega sin resolver.

## 4. Verificador y CI

- [ ] 4.1 Crear `maestria/flutter/verificar.dart` que ejecute `flutter test hidden/` como proceso hijo y traduzca el resultado a un mensaje por estado incumplido sin imprimir la solución; verificar que termina con código 0 con la entrega resuelta y con código distinto de 0 cuando no lo está.
- [ ] 4.2 Añadir un segundo job a `.github/workflows/ci.yml` que configure Flutter SDK y ejecute `flutter pub get`, `flutter analyze` y `flutter test` con `maestria/flutter/` como directorio de trabajo; verificar que el job Dart existente conserva sus pasos originales y que el job nuevo no modifica el job anterior.

## 5. Integración y documentación

- [ ] 5.1 Registrar el ejercicio en `maestria/evidencia.json` y añadir celdas de nivel de transferencia en `maestria/COMPETENCIAS.md`; verificar que `dart run maestria/progreso.dart --validar` termina con código 0 y que el informe marca la transferencia como pendiente antes de resolver el ejercicio.
- [ ] 5.2 Ampliar `docs/MAESTRIA.md` con el propósito del puente Flutter, el prerrequisito de Flutter SDK, los comandos del paquete anidado y la relación con `Result`, estados `sealed` y repositorios inyectados; verificar que los comandos documentados funcionan desde la raíz o desde `maestria/flutter/` según corresponda.
- [ ] 5.3 Verificar la compatibilidad final con `dart analyze`, `dart test`, `flutter analyze` y `flutter test` desde `maestria/flutter/`; verificar que ningún archivo de `modules/`, `practicas/`, `proyectos/`, `lib/`, `test/` ni el `pubspec.yaml` raíz aparece modificado.
