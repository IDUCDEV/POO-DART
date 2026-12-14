# Reto 25 - Patrones estructurales y de comportamiento

## Objetivo

Implementar patrones que resuelven problemas reales de composición: especificaciones
combinables y un decorador de caché que no cambia el contrato del repositorio.

## Consigna

Implementa en `practicas/25-patrones-estructurales-comportamiento/entrega.dart`:

1. `PedidoMayorA` que extienda `base.Especificacion<base.Pedido>` y devuelva `true`
   cuando el total del pedido supere el umbral.
2. `PedidoExpress` que extienda `base.Especificacion<base.Pedido>` y devuelva `true`
   solo para pedidos con envío express.
3. `RepositorioConCache` que implemente `base.RepositorioPedidos` y envuelva otro
   repositorio:
   - `buscar` devuelve de caché si ya se consultó ese id, sin llamar al interno;
   - cachea también el resultado ausente (`null`);
   - `guardar` invalida la entrada de ese id antes de delegar en el interno;
   - expone contadores `aciertos` y `fallos` (opcional, pero útil para observar el patrón).

No cambies la interfaz `base.RepositorioPedidos`: el decorador debe ser sustituible por
el repositorio que envuelve.

## Criterios de aceptación

- `PedidoMayorA` y `PedidoExpress` respetan su condición.
- `y`, `o` y `no` funcionan sobre tus especificaciones (los hereda de la clase base).
- La segunda búsqueda de un id no incrementa las consultas del repositorio interno.
- Los resultados ausentes también se cachean.
- `guardar` invalida la caché y la siguiente búsqueda ve el dato nuevo.
- `dart analyze` no reporta issues en tu entrega.

## Pista

Un decorador envuelve y delega; no reimplementa el almacenamiento. Para la caché,
`Map.containsKey` distingue "no consultado" de "consultado y ausente".

## Verificación

```bash
dart run practicas/25-patrones-estructurales-comportamiento/verificar_entrega.dart
```
