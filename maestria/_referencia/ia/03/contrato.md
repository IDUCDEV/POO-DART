# Contrato de referencia — kata 03

## INTENCION

Representar un importe como value object que solo pueda existir con un estado válido.

## INVARIANTES

Ninguna instancia tiene centavos negativos; la igualdad compara todos los campos que identifican el valor.

## LIMITES

La validación vive en la factory de la clase de dominio; el constructor es privado.

## CRITERIOS

El fitness test de constructor privado falla con el generado y pasa con la forma privada más factory; intentar construir un importe negativo lanza antes de crear la instancia.
