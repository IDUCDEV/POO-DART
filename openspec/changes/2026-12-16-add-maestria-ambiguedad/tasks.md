# Tasks

## 1. Andamiaje y convención

- [ ] 1.1 Crear `maestria/ambiguedad/` con tres subdirectorios numerados y en kebab-case para los proyectos 01, 08 y 10; verificar con `find maestria/ambiguedad -type d` que cada ejercicio tiene los ocho archivos previstos.
- [ ] 1.2 Redactar la convención común: `change-request.md` omite tres decisiones, `preguntas.md` exige tres preguntas, `pistas.md` tiene tres niveles, `respuestas.md` lleva aviso de cerrado y `decisiones.md` exige decisión, alternativa y consecuencias; verificar que la convención aparece en `docs/MAESTRIA.md`.

## 2. Ejercicio 01 — biblioteca con monedas

- [ ] 2.1 Redactar `contexto.md` y `change-request.md` anclados a `proyectos/01-sistema-biblioteca` y `test/proyectos/proyecto_01_biblioteca_test.dart`, dejando sin fijar moneda, redondeo y conservación de importes antiguos; verificar que esas tres reglas solo aparecen en `respuestas.md`.
- [ ] 2.2 Crear `preguntas.md` vacío para el estudiante, `respuestas.md` con las tres decisiones, `pistas.md` con tres niveles y `decisiones.md` con la estructura de ADR breve; verificar que el marcado de cerrado es visible al abrir `respuestas.md`.
- [ ] 2.3 Crear `entrega.dart` con la fachada de multas por moneda y el verificador que ejecuta el test del proyecto 01 y comprueba el nuevo comportamiento; verificar que con `entrega.dart` sin resolver falla por preguntas y por el cambio, y que con la referencia aplicada termina con código 0.

## 3. Ejercicio 02 — tarifas con cobertura nueva

- [ ] 3.1 Redactar `contexto.md` y `change-request.md` anclados a `proyectos/08-motor-tarifas-envio`, dejando sin fijar la nueva zona, el tope por paquete y el tratamiento de exclusiones; verificar que las tres decisiones faltan en el enunciado y están en `respuestas.md`.
- [ ] 3.2 Crear los archivos de preguntas, respuestas, pistas y decisiones con la misma convención del ejercicio 01; verificar que el verificador rechaza un `decisiones.md` sin alternativa descartada.
- [ ] 3.3 Crear `entrega.dart` y el verificador que ejecuta el test del proyecto 08 y comprueba la nueva cobertura; verificar que el verificador distingue una regresión del contrato anterior de un cambio nuevo incompleto.

## 4. Ejercicio 03 — capstone con auditoría

- [ ] 4.1 Redactar `contexto.md` y `change-request.md` anclados a `proyectos/10-capstone-arquitectura`, dejando sin fijar qué eventos se registran, dónde se persisten y quién puede consultarlos; verificar que las tres decisiones solo están en `respuestas.md`.
- [ ] 4.2 Crear los archivos de preguntas, respuestas, pistas y decisiones; verificar que `entrega.dart` no importa infraestructura desde el dominio del capstone y que el fitness test del proyecto 10 sigue pasando.
- [ ] 4.3 Crear el verificador que ejecuta el test del proyecto 10 y comprueba el registro de auditoría; verificar que falla con preguntas ausentes y pasa con la entrega resuelta.

## 5. Integración y documentación

- [ ] 5.1 Añadir una entrada por ejercicio a `maestria/evidencia.json` y celdas de nivel de decisión en `maestria/COMPETENCIAS.md`; verificar que `dart run maestria/progreso.dart --validar` termina con código 0 y que el informe marca como pendientes los ejercicios no resueltos.
- [ ] 5.2 Ampliar `docs/MAESTRIA.md` con el flujo preguntas, respuestas, decisión, entrega, los comandos de los verificadores y la rúbrica breve de preguntas concretas; verificar que cada comando documentado funciona desde la raíz.
- [ ] 5.3 Comprobar que ningún verificador lee `respuestas.md` ni importa `maestria/_referencia/`; verificar con `grep -R "respuestas.md\|_referencia" maestria/ambiguedad/*/verificar.dart` que no hay coincidencias.
- [ ] 5.4 Verificar la compatibilidad con `dart analyze` y `dart test`, y revisar con `git status --short` que no se modificaron `proyectos/`, `test/proyectos/`, `lib/`, `modules/`, `practicas/`, `pubspec.yaml` ni `.github/`; verificar que los tres comandos terminan sin errores.
