# Revisión de referencia — kata 02

- ID: INV-02

## Decisión

Declarar que el dominio recibe el reloj y prohibir `DateTime.now()` en su código.

## Alternativa descartada

Ajustar el número de días para compensar la fecha actual.

## Consecuencia

La vigencia pasa a ser reproducible y testeable con fechas fijas.

## Cuándo no aplicar

Cuando el caso de uso necesite deliberadamente la hora real; en ese momento la hora se inyecta desde el composition root.
