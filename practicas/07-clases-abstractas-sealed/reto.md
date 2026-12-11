# Reto 07 - Clases abstractas avanzadas y sealed

## Objetivo
Usar clases abstractas, una interfaz implícita y una jerarquía `sealed` con `switch` exhaustivo.

## Consigna
1. Crea una clase abstracta `Figura` con `nombre` y método `area()`.
2. Implementa `Rectangulo` y `Circulo`.
3. Define una interfaz implícita `Dibujable` (`String dibujar()`) e impleméntala en al menos una figura.
4. Modela un resultado `sealed` (`ResultadoCalculo`) con variantes de éxito y error.
5. Crea una función que calcule el área de forma segura y otra que describa el resultado con `switch`.

## Criterios de aceptación
- `Figura` no se instancia directamente.
- El `switch` sobre `ResultadoCalculo` cubre todas las variantes.
- La solución se ejecuta con `dart run`.
