# Convención de identificadores y manifiesto

La convención es común a los cuatro ejercicios. El sufijo `nn` son dos dígitos.

| Prefijo | Significado | Ejemplo |
|---|---|---|
| `Rnn` | Requisito | `R01` |
| `Enn` | Elemento del modelo | `E01` |
| `Snn` | Símbolo del API Dart | `S01` |
| `Tnn` | Test existente | `T01` |

`elementos.json` es la fuente de verdad de la verificación:

```json
{
  "clases": ["C1"],
  "relaciones": ["C1 --> C2"],
  "mensajes": ["S1: cobrar"],
  "estados": ["E1 --> E2: aprobar"],
  "flechas_prohibidas": ["Dominio --> Infraestructura"],
  "api": "lib/proyectos/ejemplo.dart",
  "requisitos": ["R01"]
}
```

Todas las claves están presentes, aunque un ejercicio no use alguna; se deja una lista vacía. Los valores son literales que el verificador busca en el texto Mermaid, con espacios normalizados. Las flechas prohibidas se tratan al revés: si aparecen, el ejercicio falla. `api` es una ruta relativa a la raíz del repositorio y debe existir. `requisitos` declara las filas obligatorias de `trazabilidad.md`.
