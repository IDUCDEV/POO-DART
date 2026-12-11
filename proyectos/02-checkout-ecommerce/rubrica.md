# Rúbrica — Proyecto 02: Checkout e-commerce

## Value objects y operadores (20)

- [ ] `Dinero` tiene `==`, `hashCode`, suma, resta y multiplicación (10)
- [ ] La resta y los descuentos nunca producen importes negativos (10)

## Carrito y repositorio (20)

- [ ] `Carrito` agrega/quita por SKU usando `RepositorioProductos` (10)
- [ ] Calcula unidades, líneas y subtotal correctamente (10)

## Patrón Strategy (20)

- [ ] `PoliticaDescuento` es una interfaz (5)
- [ ] Implementa `SinDescuento`, `DescuentoPorcentaje` y `DescuentoFijo` (15)

## Estados y flujo (20)

- [ ] `Pedido` respeta el ciclo creado → pagado → enviado (10)
- [ ] Las transiciones inválidas lanzan una excepción de dominio (10)

## Eventos y Stream (10)

- [ ] `ServicioCheckout` publica los tres eventos por un `Stream` (10)

## Serialización (10)

- [ ] `EventoPedido` es `sealed` y reconstruye la subclase por `tipo` (5)
- [ ] Los campos inválidos lanzan `FormatException` (5)

## Calidad y verificación (10)

- [ ] `dart analyze` sin issues (5)
- [ ] Tests de referencia en verde (5)

## Total: 110 → normalizado a 100
