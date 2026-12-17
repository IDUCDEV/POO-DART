# Revisión de referencia — kata 04

- ID: INV-04

## Decisión

Usar una decisión exhaustiva sobre las variantes en lugar de un campo opcional.

## Alternativa descartada

Añadir más texto de reserva al campo opcional.

## Consecuencia

Si aparece una variante nueva, el compilador obliga a revisar la etiqueta antes de compilar.

## Cuándo no aplicar

Cuando la etiqueta sea solo una pista opcional para la interfaz y exista una ruta por defecto explícitamente aceptada.
