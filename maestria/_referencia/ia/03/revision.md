# Revisión de referencia — kata 03

- ID: INV-03

## Decisión

Sustituir el constructor público por un constructor privado y una factory que valide los centavos.

## Alternativa descartada

Validar en `main()` antes de llamar al constructor.

## Consecuencia

La regla pasa a estar garantizada por el tipo: ningún llamador puede saltársela.

## Cuándo no aplicar

Cuando el valor sea un dato de transporte sin invariantes propias; ahí basta un DTO con validación en la frontera.
