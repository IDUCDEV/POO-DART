# Change request — auditoría de aprobaciones

> Solo lectura. No escribas aquí tus decisiones: usa `preguntas.md`.

Cumplimiento quiere poder responder quién aprobó un gasto y cuándo. Hoy esa información vive solo en el estado de la solicitud y no se puede consultar después. Se pide una fachada que registre los cambios de estado que correspondan y exponga un método de consulta.

La petición no fija tres puntos:

- Qué transiciones generan un evento de auditoría.
- Dónde se guarda el registro y con qué dependencia.
- Quién puede consultarlo y qué ven los demás perfiles.

Antes de programar, escribe en `preguntas.md` las preguntas que necesitas para cerrar esos tres puntos. Las respuestas están en `respuestas.md`, pero consulta ese archivo solo después de haber escrito tus preguntas.
