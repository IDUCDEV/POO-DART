# Reto 21 - Extension types y seguridad de tipos

## Objetivo
Modelar identificadores y correos con extension types validados que no puedan confundirse entre sí.

## Consigna
1. Implementa en `lib/practicas/solucion_21_extension_types.dart`:
   - `extension type UserId(String value)` con factory `UserId.parse` que recorte espacios y lance `ArgumentError` si queda vacío;
   - `extension type Email(String value)` con factory `Email.parse` que normalice a minúsculas y lance `ArgumentError` si no tiene forma `usuario@dominio.tld`;
   - un getter `dominio` en `Email`;
   - `String describirUsuario(UserId id)` (acepta `UserId`, nunca `Email`).
2. Crea `practicas/21-extension-types-seguridad-tipos/solucion.dart` que importe la API y demuestre la creación, normalización y validación.

## Criterios de aceptación
- `UserId.parse(' 42 ')` produce `UserId` con valor `'42'` y `Email.parse('A@B.COM')` produce `'a@b.com'`.
- Un identificador vacío y un correo inválido lanzan `ArgumentError`.
- `Email.dominio` devuelve la parte tras `@`.
- `describirUsuario` solo acepta `UserId` (el compilador rechaza un `Email`).
- El código compila con SDK `^3.3.0` y la solución se ejecuta con `dart run`.
