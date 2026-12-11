# Reto 02 - Encapsulamiento

## Objetivo
Proteger el estado interno de un objeto usando atributos privados y métodos de acceso controlado.

## Consigna
1. Crea una clase `CajaFuerte` con un atributo privado `_codigo` y un atributo privado `_contenido`.
2. Expón un getter para leer el contenido solo cuando la caja esté abierta (o devuelve un mensaje adecuado).
3. Implementa `abrir(String codigo)` y `cerrar()` para controlar el acceso.
4. En `main`, demuestra que no se puede acceder/modificar el estado sin pasar por los métodos.

## Pista
En Dart la privacidad por convención se logra con prefijo `_`.
