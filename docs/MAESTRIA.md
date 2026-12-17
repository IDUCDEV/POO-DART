# Tier de maestría

Este tier responde a una pregunta que la ruta de aprendizaje no responde por sí sola: **¿qué dominio de verdad tengo?** La ruta 01-25 y los proyectos 01-10 dicen qué contenidos existen; la matriz de competencias dice qué comportamiento observable demuestra cada nivel.

No es un contenido nuevo que sustituya a los módulos: es una capa de medición que se apoya en los ejemplos, las prácticas y los proyectos ya presentes, sin modificarlos.

## Ver tu progreso

Desde la raíz del repositorio:

```bash
dart run maestria/progreso.dart
```

El comando lee `maestria/evidencia.json`, ejecuta los verificadores disponibles e imprime una fila por competencia con el nivel alcanzado y la siguiente evidencia. N1 y N2 se apoyan en demos y tests del repositorio; N3 se apoya en los casos de detección y N4 en los ejercicios de ambigüedad. N5 sigue reservado a un cambio posterior y aparece como **pendiente** mientras su verificador no exista. Después del informe principal aparece una sección aparte con el eje de restricciones con IA, que registra detección y decisión sin sustituir a N1-N5.

Un verificador que no supera su criterio se marca como «no superada». El informe no muestra la salida de los verificadores ni fragmentos de implementaciones de referencia.

Para comprobar que el manifiesto y la matriz siguen siendo coherentes:

```bash
dart run maestria/progreso.dart --validar
```

Ambos comandos funcionan desde la raíz y solo usan la SDK de Dart.

## Cómo se organiza

| Archivo | Para qué sirve |
|---|---|
| `maestria/COMPETENCIAS.md` | Matriz N1-N5 por competencia y tabla de cobertura de los 35 temas |
| `maestria/evidencia.json` | Manifiesto: competencia, nivel, verificador y criterio observable |
| `maestria/progreso.dart` | Informe de progreso y validación del manifiesto |

Los niveles significan siempre lo mismo: **N1 reconocer, N2 reproducir, N3 detectar, N4 decidir, N5 transferir**. El orden va de menor a mayor autonomía.

## Relación con la ruta existente

- Los módulos `01-25` aportan el concepto y un ejemplo ejecutable. Sus temas aparecen en la matriz con su identificador exacto.
- Las prácticas `01-25` y sus tests en `test/practicas/` aportan la evidencia de reproducción.
- Los proyectos `01-10` y sus tests en `test/proyectos/` aportan la evidencia de integración.
- `docs/RUTA-EXTENDIDA.md` y `docs/PROYECTOS-EXTENDIDOS.md` siguen siendo la guía de contenidos; este documento es la guía de medición.

La verificación base del repositorio no cambia:

```bash
dart analyze
dart test
```

## Cómo usar la matriz

1. Abre `maestria/COMPETENCIAS.md` y elige una fila.
2. Ejecuta `dart run maestria/progreso.dart` para ver qué nivel tienes ya demostrado.
3. Mira la celda del siguiente nivel: describe la acción que debes realizar y el artefacto que la demuestra.
4. Cuando los verificadores de decisión y transferencia estén disponibles, sus comandos se documentarán aquí y el informe dejará de marcarlos como pendientes.

La matriz no puntúa horas ni lecturas: solo artefactos verificables.

## Casos de detección

La detección entrena la lectura crítica: encontrar un defecto sutil en código ajeno, explicarlo y corregirlo sin que la solución esté a la vista. Cada caso parte de un tema ya visto en los módulos 14, 16, 17, 24, 09 o 10 y se resuelve en tres pasos: analizar `caso.dart`, declarar el hallazgo en `respuesta.md` y corregir `parche.dart`.

| Caso | Familia | Identificador |
|---|---|---|
| `01-igualdad-sin-hashcode` | Igualdad sin `hashCode` | `EQ-01` |
| `02-sustitucion-lsp` | Sustitución que rompe LSP | `LSP-01` |
| `03-reloj-oculto-dominio` | `DateTime.now()` en el dominio | `RELOJ-01` |
| `04-suscripcion-stream` | Suscripción de stream sin cancelar | `STREAM-01` |
| `05-copia-superficial` | `copyWith` superficial sobre objeto mutable | `COPIA-01` |
| `06-constructor-sin-validacion` | Constructor que evita la validación | `CTOR-01` |
| `07-dependencia-infraestructura` | Dependencia de infraestructura en el dominio | `CAPA-01` |
| `08-valor-anulable` | Acceso inseguro a valor anulable | `NULL-01` |

### Formato de respuesta

Cada `respuesta.md` usa esta plantilla, con los cinco campos por defecto y el conteo de pistas:

```markdown
- ID: 
- LINEA: 
- PRINCIPIO: 
- CONSECUENCIA: 
- CORRECCION: 

PISTAS_USADAS: 0
```

Los identificadores posibles aparecen en la plantilla, pero no se indica cuál corresponde al caso. El verificador comprueba que los cinco campos estén completos, que el identificador declarado pertenezca al caso y que el parche corrija el comportamiento. Si falta un campo, nombra el campo; si el identificador es incorrecto, no revela cuál sería el correcto.

### Pistas

Las pistas están en `maestria/deteccion/pistas/<caso>/` y se consultan de una en una, de la general a la concreta. Puedes parar en la primera que te baste y anotar cuántas usaste en `PISTAS_USADAS`. El conteo es informativo: no concede ni quita el nivel.

Las soluciones de referencia viven en `maestria/_referencia/`. Ningún caso, parche, respuesta ni verificador las importa: son material de consulta separado, no parte de la verificación.

### Comandos

Desde la raíz del repositorio:

```bash
dart run maestria/deteccion/casos/01-igualdad-sin-hashcode/caso.dart
dart run maestria/deteccion/casos/01-igualdad-sin-hashcode/verificar.dart
dart run maestria/deteccion/verificar.dart
```

El primero muestra la situación defectuosa; el segundo verifica un caso e imprime solo criterios cumplidos, incumplidos y pistas usadas; el tercero ejecuta los ocho casos y termina con código 0 solo si todos están resueltos. Sustituye `01-igualdad-sin-hashcode` por el directorio del caso que quieras practicar.

## Cambios de requisitos

N4 entrena la decisión: un requisito llega incompleto sobre un proyecto que ya pasa sus tests, y hay que preguntar antes de programar. Cada ejercicio de `maestria/ambiguedad/` se ancla a un proyecto existente sin copiarlo y sigue siempre el mismo flujo:

1. Lee `contexto.md` para recordar la API vigente y el test que no se puede romper.
2. Lee `change-request.md` y escribe en `preguntas.md` al menos tres preguntas concretas para Producto.
3. Solo después abre `respuestas.md`. Contiene exactamente tres decisiones que el enunciado no fija.
4. Justifica tu elección en `decisiones.md` con un ADR breve: decisión, alternativa descartada y consecuencias.
5. Implementa la fachada en `entrega.dart` y ejecuta el verificador.

| Ejercicio | Proyecto anclado | Requisito nuevo |
|---|---|---|
| `01-biblioteca-moneda` | `proyectos/01-sistema-biblioteca` | Multas expresadas en otra moneda |
| `02-tarifas-cobertura` | `proyectos/08-motor-tarifas-envio` | Zona de entrega adicional |
| `03-capstone-auditoria` | `proyectos/10-capstone-arquitectura` | Registro de aprobaciones |

Cada directorio contiene ocho archivos con los mismos nombres: `contexto.md`, `change-request.md`, `preguntas.md`, `respuestas.md`, `pistas.md`, `decisiones.md`, `entrega.dart` y `verificar.dart`. `contexto.md` y `change-request.md` son de solo lectura; `respuestas.md` está marcado como cerrado hasta que completes las preguntas. Las pistas de `pistas.md` van de la general a la concreta y no contienen la implementación.

El verificador ejecuta primero el test del proyecto original como proceso hijo. Solo si sigue en verde comprueba el nuevo comportamiento sobre `entrega.dart`, las tres preguntas y los tres apartados del ADR. Su salida no muestra respuestas ni pistas: nombra el criterio incumplido, nunca su contenido. La implementación de referencia de cada ejercicio vive en `maestria/_referencia/` y ningún verificador la importa.

### Rúbrica breve de preguntas concretas

Una pregunta útil nombra la decisión que falta y el contexto que la haría cambiar. Por ejemplo: «¿Qué moneda y tasa se aplican a las multas de socios extranjeros?» o «¿El importe en euros se conserva o se sustituye?». No puntúan las preguntas genéricas («¿qué debemos hacer?») ni las que ya están respondidas en `contexto.md`. El contador del verificador solo comprueba que haya tres; la calidad la evalúas tú al escribir el ADR.

### Comandos

Desde la raíz del repositorio:

```bash
dart run maestria/ambiguedad/01-biblioteca-moneda/verificar.dart
dart run maestria/ambiguedad/02-tarifas-cobertura/verificar.dart
dart run maestria/ambiguedad/03-capstone-auditoria/verificar.dart
dart run maestria/ambiguedad/verificar.dart
```

Los tres primeros verifican un ejercicio; el último ejecuta los tres y termina con 0 solo si todos están resueltos.

## Restricciones con IA

Este eje invierte la dirección de la detección: no corriges el código, sino que escribes la restricción que habría impedido el defecto. El flujo es siempre el mismo:

1. Abre `maestria/ia/contratos/plantilla_generacion.md` y completa **INTENCION**, **INVARIANTES**, **LIMITES** y **CRITERIOS** en el `contrato.md` de la kata. `ejemplo_completado.md` muestra los cuatro apartados desarrollados.
2. Ejecuta `generado.dart` con `dart run`. Compila y muestra un resultado incorrecto atribuible a una sola invariante ausente.
3. Escribe `revision.md`: una línea `- ID:` con un identificador de `maestria/ia/contratos/invariantes.md` y los cuatro apartados del checklist de decisión.
4. Ejecuta el verificador. No edites `generado.dart`: el verificador detecta cualquier cambio y no muestra la solución.

| Kata | Defecto observado | Pistas |
|---|---|---|
| `01-dependencia-infraestructura` | El importe sale del entorno del proceso | `maestria/ia/pistas/01.md` |
| `02-reloj-oculto` | La vigencia cambia con la fecha del sistema | `maestria/ia/pistas/02.md` |
| `03-valor-constructor-publico` | El constructor acepta un importe negativo | `maestria/ia/pistas/03.md` |
| `04-decision-incompleta` | Una variante cae en un texto genérico | `maestria/ia/pistas/04.md` |

### Formato de `revision.md`

```markdown
- ID: INV-00

## Decisión


## Alternativa descartada


## Consecuencia


## Cuándo no aplicar

```

`INV-00` es solo un ejemplo: ningún enunciado de kata indica qué identificador corresponde. El catálogo contiene más identificadores que katas. Si el verificador falla, nombra el apartado ausente o dice que el identificador no corresponde, sin revelar cuál sería el correcto.

### Fitness tests

Los fitness tests leen el código como texto, no lo importan. Cada uno acepta una ruta opcional; sin argumentos usa `maestria/ia/fitness/muestras/dominio_limpio.dart`.

| Regla | Comando |
|---|---|
| Sin `dart:io` ni `dart:convert` en dominio | `dart run maestria/ia/fitness/imports_prohibidos.dart` |
| Reloj recibido por parámetro | `dart run maestria/ia/fitness/reloj_inyectado.dart` |
| Decisión exhaustiva sobre tipo sellado | `dart run maestria/ia/fitness/decision_exhaustiva.dart` |
| Value object con constructor privado y factory | `dart run maestria/ia/fitness/constructor_privado.dart` |

Para ver un fallo, añade la muestra defectuosa:

```bash
dart run maestria/ia/fitness/imports_prohibidos.dart maestria/ia/fitness/muestras/dominio_con_io.dart
```

`dart run maestria/ia/fitness/verificar.dart` ejecuta las cuatro reglas sobre la muestra limpia y termina con 0 solo si todas pasan.

### Checklist y verificadores

```bash
dart run maestria/ia/verificar_checklist.dart
dart run maestria/ia/katas/01-dependencia-infraestructura/generado.dart
dart run maestria/ia/katas/01-dependencia-infraestructura/verificar.dart
dart run maestria/ia/katas/02-reloj-oculto/verificar.dart
dart run maestria/ia/katas/03-valor-constructor-publico/verificar.dart
dart run maestria/ia/katas/04-decision-incompleta/verificar.dart
```

El primer comando verifica la plantilla de checklist; los demás muestran el defecto de la kata 01 y comprueban cada entrega. Sustituye el directorio de la kata según lo que practiques. El verificador solo imprime nombres de criterios cumplidos e incumplidos, nunca fragmentos de la solución ni rutas hacia `maestria/_referencia/ia/`.

### Rúbrica breve del checklist

La **decisión** nombra la restricción y el mecanismo que la hace cumplir. La **alternativa descartada** nombra una opción plausible y por qué no basta. La **consecuencia** dice qué comportamiento cambia al aplicarla. **Cuándo no aplicar** delimita el contexto en que la regla sería dañina o innecesaria. El verificador comprueba presencia, no calidad: si falta un apartado, nombra ese apartado y no propone contenido.
