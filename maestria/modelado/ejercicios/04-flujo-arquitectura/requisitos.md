# Requisitos — ejercicio 04

El servicio de gastos recibe una solicitud, consulta al repositorio y aplica la política de aprobación. La arquitectura declara que la infraestructura depende de la aplicación y esta del dominio: el dominio nunca depende de infraestructura.

- **R01** — El flujo muestra la solicitud entrando al servicio, la consulta al repositorio y la decisión de aprobación.
- **R02** — La dirección de dependencias respeta la regla: infraestructura → aplicación → dominio, nunca al revés.

Dibuja un `flowchart TD` en `diagrama.md`. El verificador rechaza cualquier flecha del dominio hacia infraestructura. No edites ningún archivo de `lib/`.
