# Identificadores de invariante

Catálogo estable para las katas de `maestria/ia/katas/`. Cada kata usa exactamente un identificador, pero ningún enunciado indica cuál. El verificador solo comprueba que `revision.md` nombra el identificador esperado; no explica por qué.

| Identificador | Invariante que nombra |
|---|---|
| `INV-01` | El dominio no declara dependencias de entrada/salida. |
| `INV-02` | El dominio recibe el reloj por parámetro; no consulta la hora del sistema. |
| `INV-03` | Un value object valida en una factory que usa un constructor privado. |
| `INV-04` | Una decisión sobre un tipo sellado cubre todas las variantes. |
| `INV-05` | Un puerto sustituye al adaptador en la frontera de la capa. |

Hay más identificadores que katas. Eso es intencionado: elegir el correcto forma parte de la revisión.
