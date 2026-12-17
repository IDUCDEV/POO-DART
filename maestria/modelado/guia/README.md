# Guía de tipos de diagrama

Un diagrama no es decoración: responde a una pregunta concreta. Elige el tipo por la pregunta, no por costumbre. Los cuatro ejemplos enlazados son diagramas reales ya presentes en el repositorio; no se editan.

| Tipo | Pregunta que responde | Cuándo conviene | Cuándo no conviene | Ejemplo real |
|---|---|---|---|---|
| `classDiagram` | ¿Qué tipos existen y cómo se relacionan? | Para fijar clases, interfaces, jerarquías y cardinalidades de un dominio acotado. | Cuando lo importante es el orden de las llamadas o el paso del tiempo; una clase no muestra secuencia. | [`modules/09-composicion-y-solid/README.md`](../../../modules/09-composicion-y-solid/README.md) |
| `sequenceDiagram` | ¿Quién llama a quién y en qué orden? | Para especificar un caso de uso con varios participantes, respuestas y ramas `alt`. | Cuando el estado interno de un objeto es la parte crítica; la secuencia no enumera transiciones. | [`proyectos/07-servicio-suscripciones/enunciado.md`](../../../proyectos/07-servicio-suscripciones/enunciado.md) |
| `stateDiagram-v2` | ¿En qué estados puede estar un objeto y qué lo cambia? | Para modelar ciclos de vida con transiciones, errores y estados finales. | Cuando hay muchos objetos colaborando; un estado no representa la comunicación entre ellos. | [`proyectos/01-sistema-biblioteca/enunciado.md`](../../../proyectos/01-sistema-biblioteca/enunciado.md) |
| `flowchart` | ¿Por dónde circula el control o la dependencia? | Para decisiones algorítmicas y para hacer explícita la dirección de dependencias entre capas. | Cuando necesitas tipos y relaciones precisas; un flujo no sustituye a un modelo de clases. | [`proyectos/10-capstone-arquitectura/enunciado.md`](../../../proyectos/10-capstone-arquitectura/enunciado.md) |

## Forma canónica

Escribe siempre un bloque Mermaid delimitado por triple acento invertido y la primera línea con el tipo exacto de la tabla. Usa los alias `C`, `S`, `E` y `F` para que el verificador pueda localizar los elementos sin parsear el lenguaje:

```mermaid
classDiagram
  class C1
  class C2
  C1 --> C2
```

En secuencia, nombra los mensajes con `Snn: texto`. En estados, escribe transiciones `Enn --> Emn: acción`. En flujos, declara cada nodo con su identificador y cada flecha en una línea. La guía de cada ejercicio concreta fija los identificadores esperados en `elementos.json`.

## Trazabilidad

Toda fila de `trazabilidad.md` sigue `Rnn → Enn → Snn → Tnn`:

| Rnn | Enn | Snn | Tnn |
|---|---|---|---|
| Requisito | Elemento del diagrama | Símbolo del API Dart | Test existente |

Ninguna celda queda vacía. El verificador comprueba que cada requisito del manifiesto aparece en una fila completa y que los símbolos existen en el API declarado. La calidad semántica la evalúas tú: el verificador solo comprueba estructura.
