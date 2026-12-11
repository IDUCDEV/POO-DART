# 12 - Null Safety y Errores

## Objetivo
Dominar null safety en profundidad y modelar errores de dominio con excepciones personalizadas.

## Conceptos clave
- **Null safety**: `?`, `!`, `late`, `required`, promoción por flow analysis.
- **APIs seguras**: devolver valores nullable o lanzar errores de dominio según contrato.
- **Excepciones personalizadas**: comunican fallos de negocio con claridad.
- **Validación y recuperación**: `try/catch` para manejar errores esperados.

## Diagrama

```mermaid
flowchart TD
  A[Entrada String?] --> B{es null o vacía?}
  B -- sí --> C[ArgumentoInvalidoException]
  B -- no --> D[parsear/normalizar]
  D --> E{regla de dominio}
  E -- falla --> F[DominioException]
  E -- ok --> G[Resultado válido]
```

## Ejemplo
`ejemplo.dart` valida datos opcionales con null safety y maneja excepciones de dominio.

```bash
dart run modules/12-null-safety-y-errores/ejemplo.dart
```
