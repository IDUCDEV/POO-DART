# Reto 14 - Igualdad, inmutabilidad y value objects

## Objetivo
Implementar value objects inmutables con igualdad estructural y orden natural.

## Consigna
1. Implementa `Dinero` en `lib/practicas/solucion_14_igualdad_inmutabilidad.dart` con:
   - campos `centavos` (`int`) y `moneda` (`String`);
   - constructor normal `Dinero(centavos, moneda)` y factory `Dinero.desde(double, String)`;
   - operador `+` que rechace monedas distintas con `ArgumentError`;
   - `==`/`hashCode` basados en ambos campos y `Comparable<Dinero>`;
   - `copyWith({int? centavos, String? moneda})`.
2. Implementa `Direccion` inmutable con `calle`, `ciudad` y `etiquetas` (`List<String>`), exponiendo las etiquetas con `List.unmodifiable`, con igualdad estructural y `copyWith`.
3. Crea `practicas/14-igualdad-inmutabilidad-value-objects/solucion.dart` que importe la API y demuestre igualdad, deduplicación y copia inmutable.

## Criterios de aceptación
- Dos `Dinero` con misma cantidad y moneda son `==` y comparten `hashCode`.
- Un `Set<Dinero>` deduplica instancias equivalentes.
- Sumar monedas distintas lanza `ArgumentError`.
- `Direccion.etiquetas` no puede modificarse desde fuera.
- `copyWith` no muta el objeto original.
- La solución se ejecuta con `dart run`.
