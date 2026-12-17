# Design

## Context

El repo ya tiene verificadores de entrega con un patrón estable: una función `comprobar(nombre, prueba)` acumula fallos, imprime `OK` o una lista de fallos y usa `exitCode = 1`. Los tests de referencia viven en `test/`, pero este cambio necesita que las comprobaciones no estén a la vista del estudiante. Ver proposal.md para la motivación.

La matriz y el CLI del cambio `maestria-competencias` ya existen, así que los casos nuevos se conectan añadiendo entradas a `maestria/evidencia.json` y filas a `maestria/COMPETENCIAS.md` sin tocar sus requisitos.

## Goals / Non-Goals

**Goals:**

- Convertir defectos sutiles ya explicados en los módulos en ejercicios de detección con criterio objetivo.
- Separar la lectura del código, la explicación del fallo y la corrección, para que no baste con "hacer que pase el test".
- Permitir que el estudiante decida cuánta ayuda pide y que ese dato sea parte de la respuesta.

**Non-Goals:**

- Ocultar archivos mediante permisos o cifrado: el repositorio es de estudio y el aislamiento es convención, no seguridad.
- Añadir dependencias de mutación ni de property-based testing.
- Modificar los módulos de los que se toman los defectos ni sus soluciones.
- Integrar los casos en `dart test`: se ejecutan de forma manual o desde el informe de progreso.

## Decisions

### 1. Ocho casos, uno por familia de defecto

Se eligen ocho casos para cubrir las ocho familias del proposal: igualdad, LSP, reloj oculto, stream sin cancelar, copia superficial, validación evadida, dependencia de dominio y null safety. Un caso por familia mantiene el catálogo acotado y hace que cada verificador tenga un criterio claro. Se descartó un único caso gigante: mezclaría demasiados principios y arruinaría la calibración de dificultad.

### 2. Código que analiza limpio

`caso.dart` y `parche.dart` SHALL compilar y pasar `dart analyze` con `// ignore:` puntuales y justificados cuando el defecto sea detectable por el analizador. No se excluye el directorio del análisis: la compatibilidad con la suite base exige que `dart analyze` siga limpio desde la raíz. Se descartó relajar `analysis_options.yaml` porque debilitaría la verificación de todo el repositorio.

### 3. Pruebas ocultas dentro del verificador

Cada `verificar.dart` contiene sus propias comprobaciones en código Dart, siguiendo el patrón `comprobar(nombre, prueba)` de las prácticas 22-25. Se descartó ponerlas en `test/`: el estudiante las vería al abrir el directorio y el proposal compromete la suite base sin cambios.

### 4. Respuesta en Markdown con formato estricto

`respuesta.md` usa una lista de entradas con campos `ID`, `LINEA`, `PRINCIPIO`, `CONSECUENCIA` y `CORRECCION`, más `PISTAS_USADAS`. El verificador hace un parseo línea a línea sin dependencias. Se descartó JSON: obligaría al estudiante a escapar texto descriptivo y añadiría ruido frente a un formato ya familiar en el repo.

### 5. Identificadores estables por defecto

Cada caso publica en su enunciado los identificadores posibles (por ejemplo `EQ-01`, `LSP-01`) sin decir cuál está presente. El verificador compara los identificadores declarados con los del caso. Así se puede comprobar la identificación sin revelar la respuesta en el mensaje de error.

### 6. Pistas como decisión del estudiante

Las tres pistas viven en archivos separados, numeradas de general a concreta. Ninguna contiene el parche completo. El contador `PISTAS_USADAS` es autorreportado y se usa solo para el informe de progreso, no para conceder o quitar el nivel: se descartó penalizarlo porque convertiría la ayuda en un castigo y desincentivaría su uso.

### 7. Referencia aislada

`maestria/_referencia/` contiene una versión corregida por caso. Ningún caso, parche, respuesta o verificador la importa. El verificador no la lee: sus pruebas son propias. Se acepta que el código sea visible si el estudiante explora el directorio; la convención se refuerza en `docs/MAESTRIA.md`.

## Risks / Trade-offs

- [El estudiante puede leer el código del verificador y ver las expectativas] → Las comprobaciones son comportamentales, no literalmente el parche; el riesgo residual se acepta porque no hay forma de ocultar archivos en un repo local sin añadir dependencias.
- [Los `// ignore:` pueden normalizar malas prácticas] → Cada ignore lleva una justificación corta y el parche debe eliminar los que ya no sean necesarios; el verificador no comprueba su ausencia.
- [El parseo de Markdown puede rechazar respuestas válidas con otro formato] → El enunciado muestra un ejemplo completo y el verificador nombra el campo ausente; se prioriza la robustez del formato documentado.
- [Los casos pueden quedar obsoletos si cambia el SDK] → Se comprueban con `dart analyze` y `dart run` antes de archivar el cambio; se acepta revisarlos en cambios futuros.

## Migration Plan

No hay migración: los casos son nuevos. Solo se amplían `maestria/evidencia.json`, `maestria/COMPETENCIAS.md` y `docs/MAESTRIA.md`, con entradas adicionales que no alteran las existentes.

## Open Questions

Ninguna que cambie los artefactos o las tareas. La redacción concreta de las pistas se decide durante la implementación con la restricción de que la tercera pista no contenga el parche completo.
