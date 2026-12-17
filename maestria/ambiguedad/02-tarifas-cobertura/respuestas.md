# Respuestas de Producto — ejercicio 02

> **CERRADO**: consulta este archivo solo después de completar `preguntas.md`. El verificador no lo lee.

1. **Zona nueva.** Se llama `islas` y usa una tarifa base de 1200 centavos EUR en lugar de la tarifa internacional.
2. **Tope por paquete.** El recargo por peso se limita a 2000 centavos EUR, solo para `islas`.
3. **Exclusiones.** `internacional` deja de cotizarse y se rechaza con `Err(Fallo('zona_excluida', ...))`. Centro, norte y sur siguen delegando en el servicio original.
