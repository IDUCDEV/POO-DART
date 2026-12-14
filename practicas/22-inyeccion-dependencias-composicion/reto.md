# Reto 22 - Inyección de dependencias y composición

## Objetivo

Implementar un servicio con dependencias inyectadas por constructor y comprobar que el
cableado se puede cambiar sin modificar el servicio.

## Consigna

Implementa `ServicioPedidos` en
`practicas/22-inyeccion-dependencias-composicion/entrega.dart`.

1. Recibe por constructor un `base.Reloj`, un `base.RepositorioPedidos` y un
   `base.Notificador`, y guárdalos en campos privados.
2. `crear({required String id, required int totalCentavos})` debe:
   - rechazar totales menores o iguales a cero con `ArgumentError`;
   - crear el `base.Pedido` con la fecha de `reloj.ahora()`;
   - guardarlo en el repositorio;
   - enviar una notificación que mencione el id;
   - devolver el pedido creado.
3. `totalDelDia()` debe sumar solo los pedidos cuya fecha coincida con el día que
   devuelve el reloj inyectado.
4. No crees instancias concretas dentro del servicio ni uses variables globales.

## Criterios de aceptación

- La fecha del pedido es la del reloj inyectado, no `DateTime.now()`.
- El pedido queda en el repositorio inyectado.
- El notificador recibe un mensaje por pedido creado.
- `totalDelDia` ignora pedidos de otros días.
- Dos servicios con repositorios distintos no comparten estado.
- `dart analyze` no reporta issues en tu entrega.

## Pista

Mira `modules/22-inyeccion-dependencias-composicion/ejemplo.dart` y fíjate en que
`main` es el único sitio que conoce las implementaciones concretas.

## Verificación

```bash
dart run practicas/22-inyeccion-dependencias-composicion/verificar_entrega.dart
```

El verificador comprueba tu entrega sin ejecutar los tests de referencia.
