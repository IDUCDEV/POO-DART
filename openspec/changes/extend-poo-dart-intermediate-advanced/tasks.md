# Tasks

## 1. Base de tooling y estructura verificable

- [x] 1.1 Actualizar `pubspec.yaml` con `dev_dependencies` (`lints`, `test`) compatibles con Dart ^3.0.0 y verificar con `dart pub get`.
- [x] 1.2 Crear `analysis_options.yaml` basado en `package:lints/recommended.yaml` y verificar con `dart analyze`.
- [x] 1.3 Crear la estructura `lib/practicas/` y `test/practicas/` (con utilidades/exports mínimos) y verificar que `dart test` ejecuta sin fallos de descubrimiento.
- [x] 1.4 Actualizar `README.md` documentando la ruta 06-13 y los comandos `dart analyze` / `dart test` y verificar que los comandos documentados existen y son ejecutables.

## 2. Módulos y prácticas 06-08 (POO/Dart intermedio) con tests

- [x] 2.1 Implementar `modules/06-mixins-y-extensions/` (`README.md` con diagrama + `ejemplo.dart`) y `practicas/06-mixins-y-extensions/` (`reto.md` + `solucion.dart` de referencia) cubriendo mixins/extensions; verificar con `dart run modules/06-mixins-y-extensions/ejemplo.dart` y `dart run practicas/06-mixins-y-extensions/solucion.dart`.
- [x] 2.2 Agregar código importable en `lib/` y tests en `test/practicas/` para el reto 06; verificar con `dart test test/practicas` (casos del reto 06 en verde).
- [x] 2.3 Implementar `modules/07-clases-abstractas-sealed/` y `practicas/07-clases-abstractas-sealed/` cubriendo clases abstractas avanzadas, interfaces implícitas y `sealed`; verificar con `dart run` del ejemplo y la solución.
- [x] 2.4 Agregar código importable y tests para el reto 07; verificar con `dart test` pasando los casos del reto 07.
- [x] 2.5 Implementar `modules/08-generics-y-colecciones/` y `practicas/08-generics-y-colecciones/` cubriendo generics y colecciones/iterables; verificar con `dart run` del ejemplo y la solución.
- [x] 2.6 Agregar código importable y tests para el reto 08; verificar con `dart test` pasando los casos del reto 08.

## 3. Módulos y prácticas 09-10 (diseño OOP) con tests

- [x] 3.1 Implementar `modules/09-composicion-y-solid/` y `practicas/09-composicion-y-solid/` cubriendo composición vs herencia, polimorfismo avanzado y SOLID; verificar con `dart run` del ejemplo y la solución.
- [x] 3.2 Agregar código importable y tests para el reto 09; verificar con `dart test` pasando los casos del reto 09.
- [x] 3.3 Implementar `modules/10-patrones-diseno/` y `practicas/10-patrones-diseno/` cubriendo factory, strategy y observer; verificar con `dart run` del ejemplo y la solución.
- [x] 3.4 Agregar código importable y tests para el reto 10; verificar con `dart test` pasando los casos del reto 10.

## 4. Módulos y prácticas 11-13 (Dart moderno y async) con tests

- [x] 4.1 Implementar `modules/11-enums-records-pattern-matching/` y `practicas/11-enums-records-pattern-matching/` cubriendo enums con comportamiento, records y pattern matching; verificar con `dart run` del ejemplo y la solución.
- [x] 4.2 Agregar código importable y tests para el reto 11; verificar con `dart test` pasando los casos del reto 11.
- [x] 4.3 Implementar `modules/12-null-safety-y-errores/` y `practicas/12-null-safety-y-errores/` cubriendo null safety en profundidad y manejo de errores/excepciones; verificar con `dart run` del ejemplo y la solución.
- [x] 4.4 Agregar código importable y tests para el reto 12; verificar con `dart test` pasando los casos del reto 12.
- [x] 4.5 Implementar `modules/13-async-streams/` y `practicas/13-async-streams/` cubriendo Future/async-await/manejo de errores async/Stream; verificar con `dart run` del ejemplo y la solución.
- [x] 4.6 Agregar código importable y tests para el reto 13; verificar con `dart test` pasando los casos del reto 13.

## 5. Verificación de integración

- [x] 5.1 Ejecutar `dart analyze` y `dart test` en la raíz y confirmar que todo pasa sin modificar `modules/01-05` ni `practicas/01-05`.
- [x] 5.2 Hacer smoke run de los ejemplos y soluciones 06-13 (`dart run ...`) y confirmar que la estructura/convención coincide con lo definido en specs/design.
