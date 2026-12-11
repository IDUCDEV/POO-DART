# Reto 04 - Polimorfismo

## Objetivo
Usar una interfaz común para tratar objetos de clases distintas de forma uniforme.

## Consigna
1. Crea una clase abstracta `Empleado` con un método `calcularPago()`.
2. Implementa `EmpleadoFijo` y `EmpleadoPorHoras` con cálculos diferentes.
3. En `main`, crea una lista de tipo `List<Empleado>` con ambos tipos.
4. Recorre la lista y muestra el pago de cada empleado usando la misma llamada.

## Pista
La misma llamada a `calcularPago()` debe resolver al comportamiento de cada subclase.
