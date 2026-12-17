# Revisión de referencia — kata 01

- ID: INV-01

## Decisión

Exigir en el contrato que el dominio no declare imports de entrada/salida y que reciba la tarifa como dato.

## Alternativa descartada

Parchear el cuerpo de `calcular()` para leer otra variable de entorno.

## Consecuencia

El cálculo deja de depender de dónde se ejecuta; el fitness test de dependencias pasa a ser una comprobación automática.

## Cuándo no aplicar

Cuando la regla pertenezca explícitamente al adaptador de infraestructura y no al dominio.
