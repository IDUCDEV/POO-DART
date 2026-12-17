# Tasks

## 1. Guía y convención

- [x] 1.1 Crear `maestria/modelado/guia/` con una entrada para `classDiagram`, `sequenceDiagram`, `stateDiagram` y `flowchart`, cada una con cuándo conviene, cuándo no y un enlace a un diagrama real de `modules/` o `proyectos/`; verificar que los cuatro enlaces resuelven a archivos existentes.
- [x] 1.2 Definir la convención de identificadores `Rnn`, `Enn`, `Snn` y `Tnn` y la forma de `elementos.json` con clases, relaciones, mensajes, estados y flechas prohibidas; verificar que un JSON de ejemplo parsea y que la convención aparece en `docs/MAESTRIA.md`.

## 2. Ejercicio 01 — diagrama de clases

- [x] 2.1 Crear `maestria/modelado/ejercicios/01-*` con `requisitos.md` basado en un dominio ya visto, `diagrama.md` sin resolver y `elementos.json` con las clases y relaciones esperadas apuntando a un API Dart de referencia; verificar que el JSON parsea y que la ruta del API existe.
- [x] 2.2 Crear `trazabilidad.md`, tres pistas, la referencia en `maestria/_referencia/modelado/` y el verificador que comprueba elementos Mermaid y símbolos del API; verificar que el verificador falla con `diagrama.md` vacío y termina con código 0 con la referencia aplicada.

## 3. Ejercicio 02 — diagrama de secuencia

- [x] 3.1 Crear el ejercicio 02 con mensajes declarados en `elementos.json`, `diagrama.md` editable, pistas, referencia y verificador; verificar que al faltar un mensaje el verificador nombra el tipo de elemento ausente sin mostrar el modelo completo.

## 4. Ejercicio 03 — diagrama de estados

- [x] 4.1 Crear el ejercicio 03 con estados y transiciones declarados, pistas, referencia y verificador; verificar que el verificador detecta una transición ausente y que acepta la referencia.

## 5. Ejercicio 04 — diagrama de flujo y arquitectura

- [x] 5.1 Crear el ejercicio 04 con un `flowchart`, una flecha prohibida `Dominio --> Infraestructura` en el manifiesto, pistas, referencia y verificador; verificar que la flecha prohibida hace fallar el verificador y que la referencia respeta la dirección de dependencias.

## 6. Integración y documentación

- [x] 6.1 Registrar los cuatro ejercicios en `maestria/evidencia.json` y añadir celdas de modelado y decisión en `maestria/COMPETENCIAS.md`; verificar que `dart run maestria/progreso.dart --validar` termina con código 0 y que el informe marca como pendientes los ejercicios no resueltos.
- [x] 6.2 Ampliar `docs/MAESTRIA.md` con la guía de tipos, el formato de trazabilidad, los comandos de los verificadores y el requisito de Mermaid; verificar que cada comando documentado funciona desde la raíz del repositorio.
- [x] 6.3 Comprobar que ningún verificador lee `maestria/_referencia/modelado/`; verificar con `grep -R "_referencia/modelado" maestria/modelado/ejercicios/*/verificar.dart` que no hay coincidencias.
- [x] 6.4 Verificar la compatibilidad con `dart analyze` y `dart test`, y revisar con `git status --short` que no se modificaron `modules/`, `proyectos/`, `lib/`, `test/`, `pubspec.yaml` ni `.github/`; verificar que los dos comandos terminan sin errores.
