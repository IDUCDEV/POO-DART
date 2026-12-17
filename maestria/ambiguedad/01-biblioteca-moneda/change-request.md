# Change request — multas para socios extranjeros

> Solo lectura. No escribas aquí tus decisiones: usa `preguntas.md`.

Producto quiere que, al devolver un libro tarde, el sistema informe también la multa en la moneda del socio. Hoy `Biblioteca.devolver` devuelve un único `Dinero` en EUR y la política de multas solo trabaja con esa tarifa.

El equipo debe preparar una fachada que calcule la multa y exponga el resultado en las dos monedas. La petición no fija tres puntos:

- La moneda de destino y la tasa de conversión que hay que aplicar.
- El criterio para pasar el resultado convertido a centavos enteros.
- El tratamiento del importe en euros que ya devuelve la política actual.

Antes de programar, escribe en `preguntas.md` las preguntas que necesitas para cerrar esos tres puntos. Las respuestas están en `respuestas.md`, pero consulta ese archivo solo después de haber escrito tus preguntas.
