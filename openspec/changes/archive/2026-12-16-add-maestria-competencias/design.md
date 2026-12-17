# Design

## Context

El repositorio ya tiene tres capas consolidadas con la misma convención: `modules/` (concepto + ejemplo), `practicas/` (reto + solución + verificador) y `proyectos/` (enunciado + starter + solución + test). Los verificadores de entregas ya comunican resultado con código de salida 0/1, y la suite base corre con `dart analyze` y `dart test`. Ver proposal.md para la motivación.

La restricción que moldea la solución es que la medición tiene que apoyarse en esos artefactos sin editarlos: cualquier cambio en ellos rompería la garantía de compatibilidad que ya declaran las specs de las rutas 01-25 y 01-10.

## Goals / Non-Goals

**Goals:**

- Hacer explícito qué significa dominar cada tema con una matriz legible por el estudiante.
- Producir un informe reproducible a partir de verificadores ya ejecutables, sin duplicar su lógica.
- Distinguir "evidencia no disponible todavía" de "evidencia intentada y no superada".

**Non-Goals:**

- Crear los katas de detección, los change requests ni el tier Flutter: esos son cambios posteriores; aquí solo se define cómo se medirán.
- Sustituir `dart test` ni `dart analyze` por un sistema propio de verificación.
- Modificar el `README.md` raíz, los módulos, las prácticas, los proyectos, `lib/`, `test/` o `pubspec.yaml`.
- Mostrar soluciones de referencia desde el informe de progreso.

## Decisions

### 1. Matriz en Markdown + manifiesto en JSON

La matriz legible vive en `maestria/COMPETENCIAS.md`; los datos que consume el CLI viven en `maestria/evidencia.json`. Se descartó un único archivo YAML como fuente de verdad: obligaría al estudiante a leer un formato nuevo para ver su progreso y haría menos visible la matriz. Se descartó también derivar la matriz leyendo los `README.md`: acoplaría el informe a cambios de redacción.

### 2. Niveles con semántica fija

N1 reconocer, N2 reproducir, N3 detectar, N4 decidir, N5 transferir. Fijar la semántica evita que cada competencia invente su propia escala. El orden es de menor a mayor autonomía y es el mismo en todas las filas.

### 3. El CLI ejecuta verificadores, no reimplementa criterios

`maestria/progreso.dart` usa `Process.run` sobre la ruta declarada en el manifiesto y solo interpreta el código de salida. Así, cuando un cambio posterior añada un kata o un change request, basta con añadir una entrada al manifiesto. Se descartó analizar el código fuente dentro del CLI: sería frágil y duplicaría reglas ya escritas en los verificadores.

### 4. Pendiente no es fallo

Si la ruta del manifiesto no existe, la evidencia se reporta como `pendiente` y no cuenta como nivel fallido. Si existe y devuelve código de salida distinto de 0, el nivel no se concede y se muestra el criterio incumplido. Esto permite publicar la matriz antes de que existan los otros tres cambios del tier.

### 5. Informe ciego por diseño

El CLI suprime la salida sin procesar del verificador y muestra únicamente la etiqueta del criterio y su estado. Nunca imprime rutas de `maestria/_referencia/`. Se conserva la salida completa solo al ejecutar el verificador de forma directa, que es una decisión consciente del estudiante.

### 6. Validación dentro del propio CLI

Se añade `dart run maestria/progreso.dart --validar` para comprobar que el JSON tiene la forma esperada y que las competencias del manifiesto aparecen en la matriz. Se descartó añadir un test en `test/`: el proposal compromete la suite base sin cambios y este cambio solo entrega documentación y una herramienta.

## Risks / Trade-offs

- [La matriz y el manifiesto pueden divergir con futuros cambios] → El modo `--validar` comprueba la coherencia y se ejecuta antes de cerrar cada cambio posterior.
- [Ejecutar verificadores puede ser lento a medida que crece el tier] → Se ejecutan en secuencia con un límite de tiempo por verificador y se muestra progreso por competencia; el costo es aceptable para un informe manual.
- [Un verificador con salida engañosa podría filtrar pistas] → El CLI ignora `stdout`/`stderr` y usa solo el código de salida; la etiqueta del criterio proviene del manifiesto, no del verificador.
- [La matriz puede quedarse desactualizada si se añaden módulos nuevos] → La cobertura se valida comparando los temas existentes antes de archivar cambios futuros; se acepta como riesgo documentado porque este cambio no modifica la ruta 01-25.

## Migration Plan

No hay migración: el cambio es aditivo. Los cuatro archivos nuevos y el directorio `maestria/` se pueden retirar borrándolos sin afectar a los directorios existentes ni a la suite base.

## Open Questions

Ninguna que cambie el alcance, la forma de los artefactos o las tareas. Los contenidos concretos de cada celda de la matriz se deciden durante la implementación a partir de los temas ya documentados en `modules/` y `proyectos/`.
