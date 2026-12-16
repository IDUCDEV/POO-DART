# Design

## Context

Los proyectos 01, 08 y 10 tienen enunciado, rúbrica, `starter/`, `solucion/`, API en `lib/proyectos/` y tests en `test/proyectos/`. Los verificadores de starter existentes ya demuestran que un script puede comprobar una entrega con `exitCode` sin tocar la suite. Ver proposal.md para la motivación.

El cambio `maestria-competencias` entrega la matriz y el CLI de progreso, y `maestria-deteccion` establece la convención de pistas y de `maestria/_referencia/`; este cambio reutiliza ambas convenciones.

## Goals / Non-Goals

**Goals:**

- Simular la llegada de un requisito nuevo sobre un sistema que ya pasa sus tests.
- Hacer explícitas las preguntas y la decisión antes de que el código exista.
- Comprobar la evolución con el contrato anterior intacto y el nuevo comportamiento satisfecho.

**Non-Goals:**

- Calificar automáticamente la calidad de las preguntas escritas en lenguaje natural.
- Copiar los proyectos 01, 08 o 10 dentro de `maestria/`.
- Cambiar las APIs públicas existentes ni añadir casos a `test/proyectos/`.
- Añadir un framework de arquitectura ni dependencias de runtime.

## Decisions

### 1. Anclaje por referencia, no por copia

Cada `contexto.md` resume las reglas vigentes y apunta a la API y al test del proyecto original. `entrega.dart` contiene una fachada o adaptador nuevo que se apoya en esa API, no una copia del proyecto. Se descartó copiar el proyecto: duplicaría reglas y divergiría en cuanto el original cambiara.

### 2. Tres decisiones omitidas por ejercicio

Cada `change-request.md` deja sin especificar tres decisiones concretas (por ejemplo moneda, redondeo y tratamiento de importes antiguos). `respuestas.md` las revela. Se descartó un cuestionario de opciones múltiples: convertiría la ambigüedad en una lista de respuestas correctas y eliminaría la práctica de formular preguntas.

### 3. Verificación en dos fases

El verificador primero ejecuta `dart test test/proyectos/proyecto_0X_*.dart` como proceso hijo y solo después comprueba el nuevo requisito sobre `entrega.dart` con comprobaciones propias. Se descartó importar el archivo de test: no está pensado como API importable y dejaría las expectativas a la vista. Se descartó ejecutar toda la suite: haría el verificador innecesariamente lento y mezclaría regresiones ajenas al ejercicio.

### 4. Preguntas y ADR comprobados por estructura

El verificador cuenta preguntas no vacías en `preguntas.md` y exige los apartados de decisión, alternativa descartada y consecuencias en `decisiones.md`. No intenta juzgar el contenido semántico: se descartó añadir un modelo o un servicio externo porque rompería la restricción de solo SDK. La calidad se guía con una rúbrica breve en `docs/MAESTRIA.md`.

### 5. Respuestas cerradas por convención

`respuestas.md` lleva un aviso de no consultarlo antes de completar `preguntas.md`. El verificador no lee ese archivo y su salida nunca lo menciona. Se acepta que el estudiante pueda abrirlo antes de tiempo: no hay forma de hacerlo cumplir en un repositorio local sin añadir permisos o cifrado, y eso contradiría la naturaleza de estudio del proyecto.

### 6. Pistas y referencia reutilizadas

Cada ejercicio sigue la convención de tres pistas escalonadas de `maestria-deteccion`, y su implementación de referencia vive en `maestria/_referencia/`. Los verificadores no la importan. Así el informe de progreso mantiene el mismo modelo ciego en todos los ejes.

## Risks / Trade-offs

- [Ejecutar un test como proceso hijo puede fallar por entorno, no por código] → El verificador distingue "no se pudo ejecutar" de "test falló" y reporta el motivo; se requiere Dart SDK en `PATH`, que ya es prerrequisito del repo.
- [La fachada puede delegar al código original y no implementar el cambio] → Las comprobaciones nuevas atacan comportamientos que la API original no ofrece, por lo que la delegación pura no basta.
- [El conteo de preguntas no garantiza preguntas útiles] → Se documenta una rúbrica de tres preguntas concretas y se acepta la limitación; la autoevaluación queda en `decisiones.md`.
- [Un cambio futuro en los proyectos 01, 08 o 10 puede invalidar el contexto] → `maestria/progreso.dart --validar` comprueba que las rutas referenciadas existen antes de archivar cambios posteriores.

## Migration Plan

No hay migración: los ejercicios son nuevos. Solo se amplían `maestria/evidencia.json`, `maestria/COMPETENCIAS.md` y `docs/MAESTRIA.md` con entradas adicionales. Los proyectos originales no se editan.

## Open Questions

Ninguna que cambie los artefactos o las tareas. Las reglas concretas de cada cambio se redactan durante la implementación con la restricción de que `respuestas.md` contiene exactamente tres decisiones no especificadas en el enunciado.
