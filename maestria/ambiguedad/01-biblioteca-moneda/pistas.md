# Pistas — ejercicio 01

Consúltalas de una en una, de la general a la concreta. Ninguna contiene la implementación completa.

## Pista 1

La biblioteca ya sabe calcular la multa en centavos. La conversión es una responsabilidad nueva: no intentes meterla dentro de `MultaPolicy`.

## Pista 2

Aplica la tasa sobre los centavos devueltos por la política, no sobre una cantidad en euros con decimales. Después decide qué hacer con la parte fraccionaria del resultado.

## Pista 3

Tu fachada debe devolver dos valores: el `Dinero` que produjo la política original y un `Dinero` nuevo con otra moneda. No reemplaces el primero por el segundo.
