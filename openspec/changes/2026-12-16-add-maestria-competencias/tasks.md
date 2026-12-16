# Tasks

## 1. Matriz de competencias

- [ ] 1.1 Inventariar los temas de `modules/01-*` a `modules/25-*` y de `proyectos/01-*` a `proyectos/10-*`, y crear `maestria/COMPETENCIAS.md` con una fila por competencia y columnas N1 a N5; verificar que cada tema listado en `docs/RUTA-EXTENDIDA.md` y `docs/PROYECTOS-EXTENDIDOS.md` tiene al menos una fila asociada.
- [ ] 1.2 Redactar las celdas N1 a N5 con comportamientos observables en orden reconocer, reproducir, detectar, decidir, transferir; verificar que ninguna celda usa "leyó", "vio" o "pasó tiempo" como criterio.
- [ ] 1.3 Asociar a cada celda un tipo de evidencia verificable y su ubicación o ubicación futura; verificar que cada nivel del manifiesto posterior tiene una celda correspondiente.

## 2. Manifiesto y CLI de progreso

- [ ] 2.1 Crear `maestria/evidencia.json` con una entrada por competencia y nivel que contenga `competencia`, `nivel`, `verificador` y `criterio`; verificar que el archivo parsea como JSON y que no hay niveles duplicados por competencia.
- [ ] 2.2 Implementar `maestria/progreso.dart` para leer el manifiesto, ejecutar cada verificador disponible con `Process.run` e imprimir una tabla en español con competencia, nivel alcanzado y siguiente evidencia pendiente; verificar que `dart run maestria/progreso.dart` termina con código 0 y muestra una fila por competencia.
- [ ] 2.3 Implementar el modo `--validar` que comprueba la forma del JSON y que cada competencia del manifiesto existe en la matriz; verificar que `dart run maestria/progreso.dart --validar` termina con código 0 con los archivos entregados.
- [ ] 2.4 Tratar un verificador inexistente como evidencia `pendiente` en lugar de fallo; verificar que el informe inicial marca como pendientes las evidencias reservadas a los cambios de detección, ambigüedad y Flutter.
- [ ] 2.5 Suprimir `stdout` y `stderr` de los verificadores en el informe y mostrar solo la etiqueta del criterio y su estado; verificar que la salida del comando no contiene `_referencia` ni fragmentos de código de soluciones.

## 3. Documentación y verificación de la base

- [ ] 3.1 Crear `docs/MAESTRIA.md` con el propósito del tier, el comando de progreso y la relación con la ruta 01-25 y los proyectos 01-10; verificar que los comandos documentados se ejecutan desde la raíz del repositorio.
- [ ] 3.2 Verificar que no se modificaron `README.md`, `modules/`, `practicas/`, `proyectos/`, `lib/`, `test/`, `pubspec.yaml` ni el workflow de CI; verificar con `git status --short` que solo aparecen archivos nuevos bajo `maestria/` y `docs/MAESTRIA.md`.
- [ ] 3.3 Verificar la compatibilidad de la base con `dart analyze` y `dart test`, y la coherencia de los artefactos nuevos con `dart run maestria/progreso.dart --validar`; verificar que los tres comandos terminan sin errores.
