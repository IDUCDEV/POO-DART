# 19 - Serialización JSON

## Objetivo
Convertir objetos de dominio a JSON y reconstruirlos de forma segura, incluyendo jerarquías polimórficas.

## Conceptos clave
- **`jsonEncode`/`jsonDecode`**: convierten entre `String` y estructuras `Map`/`List` de `dart:convert`.
- **`toJson`/`fromJson` manual**: control explícito de campos, tipos y validación.
- **`Map<String, Object?>`**: estructura segura para representar un objeto JSON.
- **Discriminador `tipo`**: permite reconstruir la subclase correcta en una jerarquía `sealed`.
- **Pattern matching**: `switch` exhaustivo sobre el discriminador.
- **Validación defensiva**: cada campo se comprueba antes de construir el objeto y se lanza una excepción de dominio.
- **Fechas**: se serializan en ISO-8601 y se reconstruyen con `DateTime.parse`.

## Diagrama

```mermaid
flowchart LR
  A[Objeto de dominio] -->|toJson| B[Map String Object?]
  B -->|jsonEncode| C[String JSON]
  C -->|jsonDecode| B
  B -->|tipo + switch| D[Subclase correcta]
  D -->|fromJson| A
  B -. campo inválido .-> E[FormatoEventoInvalidoException]
```

## Ejemplo
`ejemplo.dart` define una jerarquía `sealed` de eventos, la serializa, la reconstruye por el discriminador `tipo` y muestra cómo se rechaza un JSON inválido.

```bash
dart run modules/19-serializacion-json/ejemplo.dart
```
