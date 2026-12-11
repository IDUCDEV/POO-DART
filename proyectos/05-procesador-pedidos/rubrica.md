# Rúbrica — Proyecto 05: Procesador de pedidos concurrente

## Modelo y validaciones (20)

- [ ] `LineaPedido` valida SKU, cantidad y precio (10)
- [ ] `Pedido` rechaza listas vacías y calcula unidades (10)

## Cola con backpressure (25)

- [ ] `agregar` espera cuando la cola está llena (10)
- [ ] `tomar` espera cuando está vacía y respeta FIFO (10)
- [ ] `cerrar` despierta consumidores y drena pendientes (5)

## Isolates (25)

- [ ] El cálculo del pedido se ejecuta con `Isolate.run` (15)
- [ ] La función de cálculo es de nivel superior y sin estado compartido (10)

## Reporte agregado (20)

- [ ] Suma pedidos, unidades y total (10)
- [ ] Acumula unidades por SKU (10)

## Determinismo y errores (5)

- [ ] Un único consumidor FIFO produce un resultado reproducible (5)

## Calidad y verificación (5)

- [ ] `dart analyze` sin issues (2)
- [ ] Tests de referencia en verde (3)

## Total: 100
