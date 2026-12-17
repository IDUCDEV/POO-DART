# Contexto — capstone con auditoría

Este ejercicio se ancla a `proyectos/10-capstone-arquitectura` y a su contrato en `test/proyectos/proyecto_10_capstone_arquitectura_test.dart`. No copies el capstone: añade una fachada que use su API pública y sus puertos.

## API de referencia que debe permanecer compatible

- Barril público: `package:dart_poo_lab/proyectos/capstone_arquitectura.dart`. No importes rutas internas de `domain/`, `application/` ni `infrastructure/` desde la fachada.
- `SolicitudGasto`, `Categoria`, `Dinero` y `EstadoSolicitud` con `Pendiente`, `Aprobada` y `Rechazada`.
- `ComposicionGastos.enMemoria` y `ComposicionGastos.persistente`; `servicio.crear`, `servicio.aprobar` y `servicio.rechazar`.
- Puertos de aplicación: `Reloj`, `Notificador`, `RepositorioGastos` y `Almacen`. `AlmacenEnMemoria` es el doble de persistencia.

## Reglas vigentes

- `servicio.crear` aprueba automáticamente los importes pequeños y deja pendientes los grandes.
- `servicio.aprobar` exige un aprobador no vacío y registra fecha y aprobador en el estado `Aprobada`.
- El dominio no importa `dart:io`, `dart:convert` ni infraestructura; el test de fitness de arquitectura lo comprueba.
- El test del proyecto es el contrato anterior: debe seguir en verde sin editarlo.

## Alcance del cambio

Se pide una fachada de auditoría que registre aprobaciones y permita consultarlas. La fachada se construye sobre la API pública del capstone; el dominio no cambia.
