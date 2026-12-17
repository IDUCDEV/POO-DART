# Pistas — ejercicio 02

Consúltalas de una en una, de la general a la concreta. Ninguna contiene la implementación completa.

## Pista 1

No hace falta añadir un valor al `enum` original: la fachada puede reconocer la zona nueva por texto y construir una tarifa propia con los tipos públicos del motor.

## Pista 2

El recargo por peso sale de `TarifaBase.estandar.porKilo` multiplicado por los kilos facturables. El tope es un `Dinero`, no un factor.

## Pista 3

Las zonas conocidas no se reescriben: conviértelas al `enum` y delega en `ServicioEnvios`. La exclusión es una rama anterior a cualquier cálculo.
