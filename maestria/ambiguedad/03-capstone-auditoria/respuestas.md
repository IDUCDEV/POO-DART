# Respuestas de Producto — ejercicio 03

> **CERRADO**: consulta este archivo solo después de completar `preguntas.md`. El verificador no lo lee.

1. **Eventos.** Solo se registra cada aprobación manual hecha con `servicio.aprobar`. Las creaciones aprobadas automáticamente y los rechazos no generan evento.
2. **Persistencia.** El registro se escribe como texto en el puerto `Almacen` inyectado. No se abre un archivo desde la fachada y no se usa `Notificador` como almacén.
3. **Consulta.** Solo devuelve eventos quien consulta con el perfil `auditor`. Cualquier otro perfil recibe una lista vacía.
