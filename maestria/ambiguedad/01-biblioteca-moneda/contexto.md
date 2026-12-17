# Contexto — biblioteca con monedas

Este ejercicio se ancla a `proyectos/01-sistema-biblioteca` y a su contrato en `test/proyectos/proyecto_01_biblioteca_test.dart`. No copies el proyecto: la fachada nueva debe apoyarse en su API pública.

## API de referencia que debe permanecer compatible

- `Dinero(centavos, moneda)`: value object con igualdad estructural; `Dinero.desde(double, moneda)` y operadores `+` y `*`.
- `MultaPolicy` con `MultaLineal` y `MultaConTope`; ambas devuelven un `Dinero`.
- `Biblioteca.devolver(String prestamoId)`: calcula los días de retraso y devuelve la multa con la política configurada.
- `Reloj` y `RelojFijo`: el tiempo llega siempre por inyección.

## Reglas vigentes

- La tarifa diaria por defecto son 50 centavos en EUR.
- `MultaLineal` multiplica la tarifa por los días de retraso; un retraso negativo cuenta como cero.
- Sumar dos `Dinero` de monedas distintas lanza `ArgumentError`.
- El test del proyecto comprueba la igualdad estructural, las multas, el plazo, el JSON del catálogo y los límites de préstamo. Ese test es el contrato anterior: debe seguir en verde sin editarlo.

## Alcance del cambio

Se pide una fachada nueva que informe la multa en una moneda adicional sin sustituir la API existente. La fachada recibe la tasa y la moneda de destino, y devuelve el importe original junto al convertido.
