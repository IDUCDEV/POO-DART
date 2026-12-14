# Reto 24 - Errores como valores e invariantes

## Objetivo

Modelar fallos esperados con un `Resultado` sellado y garantizar con smart constructors
que los valores de dominio siempre son válidos.

## Consigna

Implementa en `practicas/24-errores-como-valores-invariantes/entrega.dart`:

1. `Email` con constructor privado `Email._(String)` y un método estático
   `Email.parse(String)` que devuelva `base.Resultado<Email>`:
   - normaliza con `trim()` y minúsculas;
   - si no cumple una forma básica `usuario@dominio.tld`, devuelve `base.Fallo<Email>`;
   - si es válido, devuelve `base.Ok<Email>`.
2. `Edad` con constructor privado y `Edad.parse(int)` que devuelva
   `base.Resultado<Edad>` y rechace valores fuera de `0..120`.
3. `Usuario` con campos `Email email` y `Edad edad`.
4. `RegistroUsuario.registrar({required String email, required int edad})` que devuelva
   `base.Resultado<Usuario>` y propague el primer fallo con su mensaje.

No puede existir un `Email` ni una `Edad` inválidos: toda creación pasa por `parse`.

## Criterios de aceptación

- `Email.parse` normaliza y acepta emails con forma válida.
- `Email.parse` y `Edad.parse` devuelven `Fallo` con un mensaje claro cuando no validan.
- `RegistroUsuario.registrar` devuelve `Ok<Usuario>` con datos válidos.
- Un email inválido o una edad fuera de rango producen `Fallo<Usuario>`.
- No hay constructores públicos que permitan saltarse la validación.
- `dart analyze` no reporta issues en tu entrega.

## Pista

Usa `switch` sobre `base.Resultado` y no recurras a `as` ni a `!`. El módulo
`24-errores-como-valores-invariantes` muestra el patrón completo.

## Verificación

```bash
dart run practicas/24-errores-como-valores-invariantes/verificar_entrega.dart
```
