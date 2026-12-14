# Proyecto 10 — Capstone de arquitectura

## Contexto

Una empresa quiere gestionar solicitudes de gasto de sus empleados. El dominio es sencillo, pero el equipo viene de un monolito donde la lógica de negocio, el acceso a datos y los `print` viven en la misma clase. Antes de crecer, quieren un **capstone de arquitectura**: el mismo negocio, pero con fronteras explícitas, dependencias hacia dentro, persistencia sustituible y pruebas automáticas que impidan que las capas se mezclen.

Este proyecto integra todo lo anterior: dominio, value objects, estados `sealed`, casos de uso, puertos y adaptadores, inyección de dependencias, errores como valores/excepciones de dominio, persistencia JSON, **composition root** y **fitness tests** de arquitectura.

## Requisitos funcionales

1. Modelar `SolicitudGasto` con id, empleado, concepto, categoría, importe, fecha y estado.
2. Validar en el dominio: id, empleado y concepto obligatorios; importe positivo.
3. Aprobar automáticamente los importes que no superan un umbral configurable (100 € por defecto).
4. Dejar pendientes los importes que superan el umbral.
5. Implementar `ServicioGastos` con `crear`, `aprobar`, `rechazar`, `pendientes`, `deEmpleado` y `totalAprobado`.
6. Persistir y recuperar solicitudes en JSON a través de un puerto `Almacen`.
7. Cablear todo en un `ComposicionGastos` con variantes en memoria, persistente y de producción.
8. Incluir un **fitness test** que verifique que el dominio no importa infraestructura ni E/S.
9. Documentar las decisiones de arquitectura en un mini-ADR.

## Reglas de negocio

- Un importe de 0 o negativo es un error de dominio.
- La política aprueba automáticamente si `importe <= límite`; si no, queda `Pendiente`.
- Solo se aprueban o rechazan solicitudes **pendientes**.
- `aprobar` exige un aprobador no vacío y registra fecha y aprobador.
- `rechazar` exige un motivo no vacío y registra fecha y motivo.
- Los ids siguen el formato `G-NNN` y continúan a partir de los datos persistidos.
- `totalAprobado` suma solo las solicitudes aprobadas.
- Un almacén con JSON corrupto debe fallar con `FormatException`, no devolver datos a medias.

## Requisitos no funcionales

- Solo SDK de Dart. Sin dependencias nuevas.
- El dominio no puede importar `dart:io`, `dart:convert`, `application/` ni `infrastructure/`.
- La aplicación no puede importar `infrastructure/`.
- La infraestructura implementa los puertos, nunca al contrario.
- El reloj es inyectable y determinista en tests.
- Limpio con `dart analyze`, verde con `dart test` y verificable con el starter.

## Arquitectura por capas

```mermaid
flowchart TD
  subgraph Infraestructura
    A1[RelojSistema / RelojFijo]
    A2[RepositorioGastosJson]
    A3[AlmacenArchivo / AlmacenEnMemoria]
    A4[NotificadorConsola / EnMemoria]
  end
  subgraph Aplicación
    B1[ServicioGastos]
    B2[RepositorioGastos]
    B3[Reloj]
    B4[Notificador]
    B5[Almacen]
  end
  subgraph Dominio
    C1[SolicitudGasto]
    C2[EstadoSolicitud sealed]
    C3[PoliticaAprobacion]
    C4[Dinero]
  end
  A1 -.-> B3
  A2 -.-> B2
  A2 --> B5
  A3 -.-> B5
  A4 -.-> B4
  B1 --> B2
  B1 --> B3
  B1 --> B4
  B1 --> C1
  B1 --> C3
  C1 --> C4
  C1 --> C2
```

La flecha de dependencia siempre apunta hacia dentro: infraestructura conoce aplicación y dominio; aplicación conoce dominio; el dominio no conoce a nadie.

## Regla de dependencias

```mermaid
flowchart LR
  I[Infraestructura] --> A[Aplicación]
  A --> D[Dominio]
  I -. prohibido .-> D
  D -. prohibido .-> A
  D -. prohibido .-> I
```

El fitness test convierte esa regla en una prueba ejecutable: si alguien importa `dart:io` en el dominio, la suite falla.

## Estados de la solicitud

```mermaid
stateDiagram-v2
  [*] --> Aprobada: crear con importe <= umbral
  [*] --> Pendiente: crear con importe > umbral
  Pendiente --> Aprobada: aprobar(aprobador)
  Pendiente --> Rechazada: rechazar(motivo)
  Aprobada --> [*]
  Rechazada --> [*]
```

## Flujo de persistencia

```mermaid
sequenceDiagram
  actor E as Empleado
  participant S as ServicioGastos
  participant R as RepositorioGastosJson
  participant A as Almacen
  E->>S: crear(...)
  S->>S: política y dominio
  S->>R: guardar(solicitud)
  R->>R: mapear a JSON
  R->>A: escribir(texto)
  S-->>E: solicitud + notificación
  Note over R,A: Al recargar, el repositorio lee y reconstruye<br/>importes, fechas y estado sellado.
```

## Formato JSON

```json
[
  {
    "id": "G-001",
    "empleadoId": "ana",
    "concepto": "Comida con cliente",
    "categoria": "comida",
    "importeCentavos": 4500,
    "moneda": "EUR",
    "creadaEn": "2026-03-01T09:00:00.000Z",
    "estado": { "tipo": "aprobada", "fecha": "2026-03-01T09:00:00.000Z", "aprobadaPor": "automática" }
  }
]
```

## Mini-ADR (decisiones a documentar)

Completa una tabla como esta en tu entrega:

| Decisión | Alternativas | Consecuencia |
|---|---|---|
| Dominio sin `dart:convert` | Serializar en el dominio | El dominio se prueba sin JSON y el formato puede cambiar sin tocarlo |
| Puertos en aplicación | Llamar directamente a `File` | La persistencia es sustituible y los tests usan memoria |
| `EstadoSolicitud` sellado | `enum` + campos opcionales | El `switch` es exhaustivo y no hay estados imposibles |
| Composition root único | Instanciar adaptadores en el servicio | El cableado se cambia en un sitio y el servicio queda testeable |
| Fitness test de imports | Revisión manual | La regla de dependencias se rompe en CI, no en producción |

## Criterios de aceptación

- **Dado** un gasto de 50 €, **cuando** se crea, **entonces** queda aprobado y se notifica.
- **Dado** un gasto de 500 €, **cuando** se crea, **entonces** queda pendiente.
- **Dado** un pendiente, **cuando** se aprueba, **entonces** registra fecha del reloj y aprobador.
- **Dado** un aprobado, **cuando** se intenta aprobar de nuevo, **entonces** lanza `GastoException`.
- **Dado** un rechazo con motivo, **entonces** el estado conserva el motivo.
- **Cuando** se guardan solicitudes en JSON y se recarga el repositorio, **entonces** se recuperan importes y estados.
- **Cuando** se sirve un JSON corrupto, **entonces** se lanza `FormatException`.
- **Cuando** se ejecuta el fitness test, **entonces** el dominio no contiene imports de E/S ni de capas externas.
- **Cuando** se ejecuta `dart analyze` y `dart test`, **entonces** todo está limpio y en verde.

## Punto de partida

- El dominio está resuelto en `starter/domain.dart`; no lo modifiques.
- Completa la capa de aplicación en `starter/application.dart`.
- Completa la infraestructura y el composition root en `starter/infrastructure.dart`.
- Verifica tu entrega con `dart run proyectos/10-capstone-arquitectura/starter/verificar_starter.dart`.
- Compara con `solucion/capstone.dart` y `lib/proyectos/capstone_arquitectura/`.
- Tests de referencia: `test/proyectos/proyecto_10_capstone_arquitectura_test.dart`.
