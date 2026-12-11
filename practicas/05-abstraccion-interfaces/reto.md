# Reto 05 - Abstracción e interfaces

## Objetivo
Definir un contrato y trabajar contra abstracciones en lugar de implementaciones concretas.

## Consigna
1. Define una interfaz/contrato `Almacenable` con métodos como `guardar(String dato)` y `leer()`.
2. Crea dos implementaciones concretas (por ejemplo `ArchivoMemoria` y `ArchivoTextoSimulado`).
3. Escribe una función que reciba un `Almacenable` y lo use sin conocer su implementación concreta.
4. En `main`, demuestra el intercambio de implementaciones.

## Pista
Puedes usar `abstract class` como contrato e `implements` en las implementaciones.
