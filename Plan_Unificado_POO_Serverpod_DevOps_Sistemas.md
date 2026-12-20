# **Plan Unificado — POO → Serverpod → DevOps (mínimo) → Diseño de Sistemas**

---

## 1\. Objetivo y criterio rector

**Meta declarada (en este orden):**

1. Dominar **POO** aplicada (en Dart/Flutter).  
2. Dominar **Serverpod** (backend full-stack en Dart).  
3. Tener **algo de DevOps** (lo justo para operar y desplegar).  
4. Entender **diseño de sistemas** (escalado, trade-offs, arquitectura).

**Criterio rector (heredado del Plan A):** la IA escribe mucho código, pero no decide el diseño. Se prioriza modelado, invariantes, contratos, fronteras y revisión por encima de memorizar sintaxis.

**Reglas de operación:**

- **70/30:** 70% construir, 30% leer. Cada bloque termina en un cambio real en el repo.  
- **Un solo “spine” (libro/recurso guía) a la vez.** El resto es referencia/consulta.  
- **Entregable verificable por bloque.** Si no hay artefacto, el bloque no se cierra.  
- **Un solo proyecto hilo conductor:** la app Flutter que nace en la Fase 1 evoluciona hasta ser la app \+ backend Serverpod de la Fase 3\. Así cada fase reutiliza la anterior.  
- **Un solo backlog numerado** (sin duplicados entre fases).

---

## 2\. Mapa rápido (visión general)

| Fase | Foco | Resultado clave | Horas estimadas\* |
| :---- | :---- | ----: | ----: |
| **0** | Base (ya hecho) | Hábitos de código limpio | 25 h (completadas) |
| **1** | POO \+ Dart \+ Flutter sólido (con tests y arquitectura) | App Flutter publicada/interna con capas, tests y CI | \~170–190 h |
| **2** | DevOps mínimo viable | Backend dockerizado con Postgres, operable por terminal | \~70–90 h |
| **3** | Serverpod (dominio profundo) | App Flutter \+ backend Serverpod con auth, DB, deploy | \~50–70 h |
| **4** | Diseño de sistemas | Documento de escalado \+ ADRs \+ diagrama C4 del sistema real | \~65 h |
| **P** | Carril paralelo (opcional, no bloquea) | Profundización según necesidad | variable |

\*Estimaciones combinadas de ambos planes (lectura/estudio \+ construcción). Ajusta a tu ritmo (8 h/sem \~ el doble de semanas; 16 h/sem \~ la mitad).

---

## 3\. Roadmap unificado (secuencia)

### Fase 0 — Base (completada)

| Nº | Recurso | Fuente | H | Entregable | Estado |
| ----: | :---- | :---- | ----: | :---- | :---- |
| 0 | Clean Code — Robert C. Martin | A y B | 25 | Checklist personal de refactor aplicado al repo | ✅ Completado |

> **Nota:** no se relee. Se usa como checklist en cada refactor (Plan A).

---

### Fase 1 — POO \+ Dart \+ Flutter sólido

**Objetivo:** pensar en objetos, modelar bien, escribir Dart/Flutter con tests y arquitectura en capas. **Spine:** Plan A (secuencia OOTP → construir → modelar/arquitectar), reforzado con TDD de Dart (Plan B).

| Nº | Recurso | Tipo | Fuente | H (ref.) | Prerreq. | Entregable verificable |
| ----: | :---- | :---- | :---- | ----: | :---- | :---- |
| 1 | The Object-Oriented Thought Process — Weisfeld | Libro | A y B | 7 | — | Tarjetas CRC \+ diagrama de clases del dominio elegido (proyecto 01 biblioteca o 04 reservas) |
| 2 | UML Distilled — Fowler | Libro (referencia) | A | 4 | \#1 | Diagramas de clase y secuencia (Mermaid) del dominio |
| 3 | A Philosophy of Software Design — Ousterhout | Libro | A | 6 | \#1 | Refactor de un módulo hacia interfaz más simple \+ notas de complejidad |
| 4 | Test Driven Development en Dart (guía) | Guía práctica | B | 20 | \#1 | Suite de tests de un módulo (ciclo red-green-refactor), integrada al repo |
| 5 | The Pragmatic Programmer — Hunt & Thomas | Libro | A | 19 | — | CI, lints, pre-commit y scripts funcionando en el repo |
| 6 | Effective Dart (oficial) | Docs (referencia) | A | 4 | Dart básico | `dart analyze` limpio \+ estilo consistente aplicado |
| 7 | Flutter Engineering | Libro (spine) | A y B | 30 | \#1-\#6 | App con capas (dominio/datos/presentación), 10–15 tests, CI verde |
| 8 | Domain-Driven Design Distilled — Vernon | Libro | A | 8 | \#8 | Modelo de dominio con value objects, agregados y tests |
| 9 | Clean Architecture — Robert C. Martin | Libro | A y B | 12 | \#8 | Diagrama de capas \+ regla de dependencias verificable en la app |
| 10 | Refactoring — Fowler | Consulta | A | 5 | \#8 | PR de refactor antes/después \+ checklist Clean Code aplicado |
| 11 | Analisis y Diseno de Sistemas | kendall and kendall | A | 5 | \#8 | Entregar sistemas completos |

**Entregable de la Fase 1 (definición de “hecho”):**

- [ ] App Flutter publicada (APK interno o TestFlight) **o** ejecutable reproducible.  
- [ ] Capas separadas (dominio / datos / presentación) y regla de dependencias respetada.  
- [ ] Tests unitarios de dominio \+ tests de widget \+ CI verde en cada push.  
- [ ] Modelo de dominio con value objects e invariantes protegidas por tipos.  
- [ ] Diagramas (CRC/clases/secuencia/capas) \+ ADRs breves en el repo.  
- [ ] Puedes explicar cualquier línea de código (propio o generado por IA).

**Estimación Fase 1:** \~135 h estudio/referencia \+ \~50 h construcción \= **\~185 h** (\~15–19 semanas a 10–12 h/sem).

---

### Fase 2 — DevOps mínimo viable

**Objetivo:** poder operar, contenerizar y desplegar el backend que construirás, sin desviarte a SRE. **Alcance deliberado:** “algo de DevOps” \= Linux \+ depuración HTTP \+ Docker \+ Postgres. **Fuera de alcance por ahora:** Kubernetes, cloud avanzada, IaC compleja (queda como opcional futuro).

| Nº | Recurso | Tipo | Fuente | H (ref.) | Prerreq. | Entregable verificable |
| ----: | :---- | :---- | :---- | ----: | :---- | :---- |
| 13 | The Linux Command Line — William Shotts (+ Linux Journey como práctica) | Libro \+ web | B | 25 (de 20+15) | — | Servidor/entorno administrado solo por terminal (usuarios, permisos, systemd/servicios básicos, logs) |
| 14 | Everything curl — Daniel Stenberg | Libro/web | B | 8 | \#13 | Colección de scripts curl para depurar una API real (auth, headers, JSON, errores) |
| 15 | Docker Deep Dive (2025) — Nigel Poulton | Libro | B | 25 | \#13 | Backend dockerizado \+ `docker-compose` con Postgres, volúmenes y redes |
| 16 | SQL Notes \+ PostgreSQL Notes for Professionals — GoalKicker (fusionados) | Libro/ref | B | 25 (de 15+20) | — | Esquema Postgres de tu app con migraciones, índices y consultas clave |

**Entregable de la Fase 2 (definición de “hecho”):**

- [ ] Puedes levantar el entorno completo con un comando (`docker compose up`).  
- [ ] Base Postgres con esquema versionado (migraciones) y datos de prueba.  
- [ ] Sabes inspeccionar logs, procesos, puertos y hacer requests de depuración con curl.  
- [ ] Todo corre en local reproducible (base para desplegar en la Fase 3).

**Estimación Fase 2:** \~83 h estudio \+ \~15 h práctica integrada \= **\~90 h** (\~8–10 semanas a 10 h/sem).

---

### Fase 3 — Serverpod (dominio profundo)

**Objetivo:** dominar Serverpod end-to-end en Dart y conectar tu app real. **Spine:** documentación oficial de Serverpod (Full-Stack Dart).

| Nº | Recurso | Tipo | Fuente | H (ref.) | Prerreq. | Entregable verificable |
| ----: | :---- | :---- | :---- | ----: | :---- | :---- |
| 17 | Serverpod — docs oficiales (Full-Stack Dart) | Docs (spine) | B | 30 | \#8 (Flutter), \#15-\#16 (Docker+Postgres) | Backend Dart con ORM, auth, endpoints y una feature realtime/stream |
| 18 | Integración Flutter ↔ Serverpod \+ despliegue | Proyecto | — | 30 | \#17 | La app de la Fase 1 consume el backend Serverpod; despliegue reproducible (Docker \+ Postgres) con migraciones |

**Entregable de la Fase 3 (definición de “hecho”):**

- [ ] Backend Serverpod propio corriendo (local y/o desplegado) con Postgres.  
- [ ] Auth funcional \+ al menos un flujo CRUD end-to-end Flutter ↔ Serverpod.  
- [ ] Migraciones de BD versionadas y reproducibles.  
- [ ] Contratos/endpoints tipados entendidos (no “caja negra”).  
- [ ] **Criterio “Serverpod dominado”:** puedes explicar y rehacer solo: modelo de datos \+ migración \+ endpoint autenticado \+ llamada desde Flutter \+ despliegue Docker.

**Estimación Fase 3:** **\~60 h** (\~6 semanas a 10 h/sem).

> **Decisión clave (Supabase vs Serverpod):**  
> 

> - El Plan B incluye **Supabase** (\#11) y **Serverpod** (\#12). Para tu meta (“dominar Serverpod”) **NO se estudian en paralelo**.  
> - **Serverpod es el eje.** Supabase queda como **opcional de contraste** (1–2 días máx.) para entender la diferencia *BaaS managed* vs *backend Dart self-hosted*. Solo si te aporta contexto; no bloquea nada.  
> - Razón: dividir foco entre dos backends distintos diluye la meta y duplica conceptos (auth, DB, storage) con APIs diferentes.

---

### Fase 4 — Diseño de sistemas

**Objetivo:** razonar escalado, trade-offs y documentar decisiones sobre el sistema que ya construiste. **Spine:** Alex Xu (2ª ed.) como libro principal; ByteByteGo Archive como consulta visual por tema (no lineal).

| Nº | Recurso | Tipo | Fuente | H (ref.) | Prerreq. | Entregable verificable |
| ----: | :---- | :---- | :---- | ----: | :---- | :---- |
| 19 | **Diseño de Sistemas: Una guía de información privilegiada (2ª ed., ES) — Alex Xu** | Libro (spine) | B \+ local | 25 | \#15-\#18 | Por capítulo clave: notas de trade-offs aplicadas a TU sistema (Flutter \+ Serverpod) \+ documento de escalado (caché, rate limits, colas, CAP, cuellos de botella) |
| 20 | Arquitectura de Software (completar autor/edición) | Libro | B | 30 | \#19 | ADRs \+ diagrama C4 de tu sistema (Flutter \+ Serverpod) |
| 21 | Documentación ágil de arquitectura — Blancarte | Libro | B | 10 | \#20 | Plantilla propia de doc de arquitectura aplicada al proyecto |

**Cómo usar \#19 (capítulos prioritarios para tu stack Flutter \+ Serverpod):**

- **Base (obligatorios):** cap. 1 (escalar de 0 a millones), cap. 2 (estimación back-of-the-envelope), cap. 3 (framework de diseño), cap. 6 (KV store / caché/consistencia), cap. 10 (notificaciones) y/o cap. 12 (chat/realtime) según tu app.  
- **Según lo que construyas:** cap. 4 (rate limiter), cap. 5 (hashing consistente), cap. 7 (ID único distribuido), cap. 8 (acortador URL / flujo request), cap. 11 (news feed) si aplica.  
- **Regla:** por cada capítulo trabajado, aterriza 1 decisión en tu sistema (nota/ADR/diagrama) — no solo resumir el libro.

**Entregable de la Fase 4 (definición de “hecho”):**

- [ ] Diagrama C4 (contexto/contenedores/componentes) del sistema real.  
- [ ] ≥3 ADRs de decisiones reales que tomaste (p. ej. Serverpod vs BaaS, modelo de auth, estrategia de caché).  
- [ ] Documento de escalado con trade-offs explícitos (no solo “usar Redis”).  
- [ ] Capítulos base de Alex Xu trabajados y aplicados al proyecto (no solo leídos).

**Estimación Fase 4:** **\~65 h** (\~6–7 semanas a 10 h/sem).

---

### Carril P — Paralelo / posterior (no bloquea la meta)

Estos ítems del Plan B son valiosos pero **no bloquean** POO → Serverpod → DevOps → Diseño de sistemas. Hazlos en paralelo (1 sesión/semana) o después, según necesidad.

| ID | Recurso | Fuente | H | Cuándo conviene | Entregable |
| :---- | :---- | :---- | ----: | :---- | :---- |
| P1 | Flutter Avanzado (resto: animaciones, performance profunda, isolates) | B | 20 | Cuando la app lo pida | Perfil de rendimiento / mejora concreta |
| P2 | Supabase (contraste BaaS) | B | 20 | Si quieres comparar con Serverpod | Proyecto pequeño Auth+RLS+Storage |
| P3 | Análisis y Diseño de Sistemas (completar autor) | B | 25 | Cuando trabajes requisitos de un producto real | Documento de requerimientos |
| P4 | Ingeniería del Software (completar autor) | B | 30 | Para formalizar proceso de equipo | Proceso de desarrollo definido |
| P5 | Estructuras de Datos — Osvaldo Cairo | B | 40 | En paralelo, 1 sesión/semana | 5 estructuras implementadas \+ análisis |
| P6 | Sistemas Operativos — Tanenbaum (opcional) | B | 40 | Solo si te interesa bajo nivel | Resumen \+ ejercicios de concurrencia/memoria |
| P7 | Redes — Kurose & Ross (cap. 1–5) | B | 25 | En paralelo, útil para depurar backend | Explicar el recorrido DNS→TCP/TLS→HTTP→servidor |

### Referencias de consulta (no lineales, no suman horas)

Material que ya tienes en `~/Descargas` para consultar por tema cuando lo necesites. **No son lectura de principio a fin** y no se suman a la estimación de horas.

| ID | Recurso (local) | Para qué usarlo | Cuándo consultarlo |
| :---- | :---- | :---- | :---- |
| R1 | **The ByteByteGo Big Archive: System Design 2025** (`Bytebytego_Big_Archive_System_Design_2025.pdf`) | Fichas/1-pagers visuales (Docker vs K8s, gRPC, escalabilidad, SQL/DB, Redis vs Memcached, S3, HTTP, SSO, CI/CD, colas, etc.) | Fase 2: Docker/HTTP/SQL. Fase 3: APIs/auth/colas/realtime. Fase 4: como apoyo visual al capítulo de Alex Xu que estés trabajando |
| R2 | Diseño de Sistemas — Alex Xu 2ª ed. (`diseo-de-sistemas-...pdf`) | Spine de Fase 4 (ya listado como \#19) | Mantenerlo como referencia también durante Fase 3 al tomar decisiones de backend |

> **Regla de uso:** “abre solo la ficha/capítulo del tema que estás implementando”. Evita leer el Archive completo (es muy extenso).

---

## 4\. Qué se unificó, qué se recortó y qué se decidió (trazabilidad)

| Decisión | Detalle |
| :---- | :---- |
| **Deduplicados** | OOTP (A\#1 \= B\#3), Flutter Engineering (A\#6 \= B\#17), Clean Code (ya hecho en ambos). |
| **Fusionados** | Effective Dart \+ El lenguaje Dart → un bloque de referencia. Linux CL \+ Linux Journey → un bloque. SQL \+ PostgreSQL Notes → un bloque. |
| **Reordenado** | TDD en Dart se mueve antes de construir la app (faltaba en A). Docker/Postgres se mueven antes de Serverpod (B ya lo sugería como prerrequisito, aquí se hace explícito). |
| **Conflicto resuelto** | Supabase vs Serverpod: **Serverpod eje**, Supabase opcional (P2). Evita bifurcar el backend. |
| **Recortado (DevOps mínimo)** | Se toma de B solo Linux, curl, Docker, SQL/Postgres. Se excluye Kubernetes/cloud/IaC avanzada por ahora. |
| **Diferido** | Flutter Avanzado completo, Fase 3 de B (requisitos/proceso), Fase 4 bajo nivel de B → carril paralelo P. |
| **Mantenido del Plan A** | Regla 70/30, un spine a la vez, entregable por bloque, proyecto hilo conductor, uso de Clean Code como checklist (no relectura), refactor continuo. |
| **Corregido** | El Plan B tenía Serverpod duplicado y numeración inconsistente; aquí queda una sola secuencia 0–21 \+ carril P. |
| **Diseño de sistemas anclado a recursos locales** | \#19 usa el PDF de Alex Xu (2ª ed.) que ya tienes como spine, con capítulos prioritarios para tu stack. `ByteByteGo Big Archive 2025` se agrega como referencia visual de consulta (R1), sin horas ni lectura lineal. |

---

## 5\. Resumen de horas (para verificar viabilidad)

| Bloque | Horas estudio/ref | Horas construcción | Total |
| :---- | ----: | ----: | ----: |
| Fase 0 (hecha) | 25 | — | 25 |
| Fase 1 POO \+ Dart \+ Flutter | \~135 | \~50 | \~185 |
| Fase 2 DevOps mínimo | \~83 | \~10 | \~93 |
| Fase 3 Serverpod | \~30 | \~30 | \~60 |
| Fase 4 Diseño de sistemas | \~50 | \~15 | \~65 |
| **Total ruta principal** | **\~323** | **\~105** | **\~428 h** |
| Carril P (opcional, completo) | — | — | \~200 h extra |

**Ritmo de referencia:**

- 8 h/semana → ruta principal en \~54 semanas (\~12–13 meses).  
- 10 h/semana → \~43 semanas (\~10 meses).  
- 12 h/semana → \~36 semanas (\~8–9 meses).

>   
> Los totales son estimaciones. La construcción real suele mandar: si ya programas en Flutter, la Fase 1 baja; si Serverpod te resulta nuevo, la Fase 3 puede subir.

---

## 6\. Dependencias (vista rápida)

```
[0 Clean Code]
      |
[1 OOTP] -> [2 UML] -> [3 Philosophy] -> [4 TDD Dart] -> [5 Pragmatic] -> [6 Effective Dart/7 Dart]
                                                                                    |
                                                                              [8 Flutter Eng (spine)]
                                                                                    |
                                                                     +--------------+--------------+
                                                                     |                             |
                                                              [9 Flutter Adv sel.]            [10 DDD Distilled]
                                                                     |                             |
                                                                     +-----------> [11 Clean Arch] +
                                                                                   [12 Refactor]
                                                                                           |
                                                                     (app Flutter lista) --+
                                                                                           |
                                                          [13 Linux] -> [14 curl] -> [15 Docker] -> [16 SQL/Postgres]
                                                                                           |
                                                                                  [17 Serverpod docs]
                                                                                           |
                                                                              [18 Integración + deploy]
                                                                                           |
                                                                              [19 Diseño de Sistemas]
                                                                                           |
                                                                              [20 Arquitectura SW]
                                                                                           |
                                                                              [21 Doc ágil arquitectura]
```

---

## 7\. Checklist de verificación (¿te conviene este plan?)

Marca esto honestamente para decidir:

- [ ] **Meta:** ¿mi prioridad real es POO → Serverpod → algo de DevOps → diseño de sistemas (en ese orden)?  
- [ ] **Alcance DevOps:** ¿me alcanza con Linux \+ Docker \+ curl \+ Postgres (mínimo viable) o necesito cloud/IaC/K8s ahora?  
- [ ] **Backend:** ¿estoy de acuerdo en enfocar **Serverpod** y dejar Supabase solo como contraste opcional?  
- [ ] **Ritmo:** ¿puedo sostener 8–12 h/semana de forma realista? (si no, recorta el carril P y mantén solo la ruta principal).  
- [ ] **Proyecto hilo conductor:** ¿tengo (o quiero elegir) un dominio para la app (ej. biblioteca/reservas) que pueda evolucionar hasta producción?  
- [ ] **Nivel actual:** ¿ya tengo la base de Dart/Flutter suficiente para arrancar en \#1/\#4, o necesito un bloque previo de "Dart desde cero"?  
- [ ] **Libros por completar:** ¿voy a confirmar autor/edición de *Flutter Engineering* (\#8) y *Arquitectura de Software* (\#20) antes de comprarlos/usarlos?  
- [ ] **Recursos locales de Diseño de Sistemas:** ¿voy a usar Alex Xu (2ª ed., PDF local) como spine de \#19 y el ByteByteGo Archive solo como consulta por ficha (sin leerlo completo)?  
- [ ] **Huecos aceptados:** me parece bien diferir Estructuras de Datos/SO/Redes al carril paralelo (no bloquean la meta).

**Si respondiste "no" a alguno, ajustes típicos:**

- *No al mínimo DevOps* → agrega un bloque de cloud/IaC después de \#15.  
- *Quiero Supabase también* → haz P2 entre la Fase 1 y la Fase 3 (suma \~20 h) pero no reemplaza Serverpod.  
- *Quiero más base algorítmica primero* → mueve P5 (Estructuras de Datos) a paralelo desde la Fase 1 (1 sesión/semana).  
- *Quiero ir más rápido* → salta \#9 (Flutter Avanzado selectivo) y \#21, y usa \#2/\#7 solo como referencia puntual.

---

## 8\. Próximo paso sugerido

1. Revisa este `.md` y marca el checklist de la sección 7\.  
2. Confirma el dominio de la app hilo conductor (biblioteca o reservas, como sugiere el Plan A).  
3. Confirma autor/edición de *Flutter Engineering*.  
4. Si te convence, el siguiente entregable útil sería convertir la Fase 1 en un **calendario semana a semana** (como el del Plan A) con tus horas reales disponibles.

---

*Documento generado a partir del texto extraído de los dos PDF fuente. Las horas son estimaciones orientativas de los planes originales; ajústalas a tu experiencia real.*