# Design

## Context

El repositorio ya tiene verificadores de entrega con código de salida 0/1, módulos que explican invariantes, encapsulación, capas y errores como valores (14, 22, 23 y 24), y un fitness test de dependencias en el proyecto 10. Los cambios anteriores del tier de maestría establecen `maestria/evidencia.json`, `maestria/COMPETENCIAS.md`, `maestria/progreso.dart`, pistas escalonadas y `maestria/_referencia/`. Ver proposal.md para la motivación.

La restricción que moldea la solución es que la revisión tiene que ser ejecutable sin servicios externos: ni modelos de lenguaje, ni red, ni dependencias nuevas, y sin tocar la suite base.

## Goals / Non-Goals

**Goals:**

- Convertir una intención de diseño en un contrato con cuatro apartados verificables antes de pedir código.
- Entrenar la detección de lo que falta en el contrato, no la corrección del código generado.
- Reutilizar los fitness tests como especificación ejecutable de las reglas de arquitectura.

**Non-Goals:**

- Optimizar prompts ni evaluar la calidad semántica del lenguaje natural.
- Llamar a un generador de código, usar APIs de IA ni requerir credenciales.
- Modificar `generado.dart` como parte de la entrega de una kata.
- Cambiar módulos, prácticas, proyectos, `lib/`, `test/`, `pubspec.yaml` ni CI.

## Decisions

### 1. Cuatro apartados fijos en el contrato

Toda plantilla de `maestria/ia/contratos/` exige intención, invariantes, límites de dependencia y criterios de aceptación. Es la misma separación que ya usan los módulos 22-25 y el fitness test del proyecto 10. Se descartó un prompt libre: no se podría comprobar. Se descartó un ADR completo: añadiría ruido para una decisión que debe escribirse antes de generar.

### 2. La kata invierte el eje de detección

La entrega es `contrato.md` y `revision.md`; `generado.dart` queda intacto. Así la habilidad practicada es "¿qué restricción faltaba?", no "cómo parcheo esto", que ya cubre `maestria-deteccion`. Se descartó pedir un parche porque duplicaría ese eje y desplazaría el foco del contrato.

### 3. Fitness tests como comprobaciones sobre archivos

Cada script bajo `maestria/ia/fitness/` lee el código de dominio como texto y busca las reglas declaradas: imports prohibidos, `DateTime.now()`, decisión exhaustiva y constructor privado. Se descartó importar el código: el objetivo es inspeccionar la frontera, no ejecutar el caso. Se descartó `package:test`: añadiría casos a la suite base, comprometida como inmutable.

### 4. Identificadores estables y verificación estructural

Cada kata publica identificadores de invariante (por ejemplo `INV-01`) sin revelar cuál corresponde al defecto. El verificador comprueba que `revision.md` nombra el identificador esperado y que `contrato.md` contiene el apartado asociado. Se descartó un juez semántico o un modelo externo: rompería la restricción de solo SDK y haría el resultado no reproducible.

### 5. Pistas y referencia reutilizadas

Las tres pistas siguen la convención de los ejes anteriores y la referencia vive en `maestria/_referencia/ia/`. Ninguna kata, fitness test, verificador ni informe la importa. El verificador no lee la referencia: sus criterios son propios.

### 6. Checklist de decisión comprobado por presencia

El checklist exige decisión, alternativa descartada, consecuencia y cuándo no aplicar. El verificador cuenta los apartados, igual que el eje de ambigüedad cuenta preguntas y ADR. No juzga el contenido: la guía en `docs/MAESTRIA.md` da una rúbrica breve.

### 7. Sin CI nueva

Los verificadores se ejecutan de forma manual o desde `maestria/progreso.dart`. `dart analyze` y `dart test` siguen siendo la única puerta automática. Se descartó un job nuevo: no hay dependencias que instalar ni artefactos que publicar.

## Risks / Trade-offs

- [La verificación estructural no garantiza contratos bien escritos] → Se documenta una rúbrica breve y se acepta la limitación, igual que en los ADR del eje de ambigüedad.
- [Las comprobaciones por texto pueden dar falsos positivos] → Cada fitness test se limita a la ruta de dominio declarada y a patrones explícitos; se revisa con `dart analyze` antes de archivar.
- [El estudiante puede leer los fitness tests y ver las expectativas] → Es el riesgo residual ya aceptado en los casos de detección; las reglas son públicas y forman parte del contrato que se quiere enseñar.
- [Un contrato demasiado rígido puede rechazar formulaciones válidas] → Cada kata exige una sola invariante clave y permite texto adicional; el verificador nombra el apartado ausente, no exige redacción literal.

## Migration Plan

No hay migración: el cambio es aditivo. Las katas, plantillas, fitness tests y su referencia se pueden retirar borrando `maestria/ia/` y `maestria/_referencia/ia/` y quitando sus entradas del manifiesto; la ruta 01-25 y los proyectos 01-10 no se tocan.

## Open Questions

Ninguna que cambie los artefactos o las tareas. Las familias concretas de defecto se eligen durante la implementación entre las ya documentadas en los módulos 14, 22, 23 y 24, con la restricción de que cada kata tenga una sola invariante clave.
