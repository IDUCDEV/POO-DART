# Pistas — puente a Flutter

Consúltalas de una en una. Ninguna contiene el código completo.

## Pista 1

`lib/entrega.dart` recibe un `RepositorioResumen`. Observa qué devuelve `obtener()` y qué estados declares en `lib/estado_pantalla.dart`.

## Pista 2

El resultado es un tipo sellado: `Exito` trae un `Resumen` y `Fallo` trae un mensaje. Necesitas convertir cada variante en un `EstadoPantalla` distinto.

## Pista 3

Usa una decisión `switch` sobre el resultado para fijar el estado, y otra sobre el estado para construir el texto. No llames a `dart:io`, `dart:convert` ni a adaptadores de persistencia desde la pantalla; el repositorio ya llegó inyectado.
