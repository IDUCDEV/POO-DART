# Reto 23 - Arquitectura por capas, puertos y adaptadores

## Objetivo

Implementar un caso de uso que dependa solo de un puerto de repositorio, de modo que la
infraestructura sea sustituible sin tocar las reglas de inventario.

## Consigna

Implementa `ServicioInventario` en
`practicas/23-arquitectura-capas-puertos-adaptadores/entrega.dart`.

1. Recibe por constructor un `base.RepositorioInventario` y guárdalo en un campo privado.
2. `registrarEntrada({sku, nombre, cantidad})`:
   - valida que `cantidad` sea positiva (`ArgumentError` si no);
   - si el producto no existe, lo crea con el stock indicado;
   - si existe, suma la cantidad al stock actual;
   - guarda el producto en el repositorio y lo devuelve.
3. `registrarSalida({sku, cantidad})`:
   - valida la cantidad;
   - lanza `StateError` si el producto no existe o si no hay stock suficiente;
   - descuenta el stock, guarda y devuelve el producto actualizado.
4. `conStockBajo(umbral)` devuelve los productos cuyo stock sea menor o igual al umbral.
5. No importes ni instancies adaptadores concretos: depende solo del puerto.

## Criterios de aceptación

- El servicio funciona con cualquier implementación de `base.RepositorioInventario`.
- Las entradas acumulan stock y las salidas lo reducen.
- Los errores de negocio se expresan con `StateError` o `ArgumentError`.
- `conStockBajo` respeta el umbral.
- Las invariantes de stock no negativos se mantienen.
- `dart analyze` no reporta issues en tu entrega.

## Pista

El adaptador en memoria de `lib/practicas/solucion_23_arquitectura_puertos.dart` sirve
para probar, pero tu servicio no debe mencionarlo. Fíjate en la dirección de dependencia
del diagrama del módulo.

## Verificación

```bash
dart run practicas/23-arquitectura-capas-puertos-adaptadores/verificar_entrega.dart
```
