# Matriz de competencias de POO y Dart

Esta matriz define qué significa dominar cada tema de la ruta 01-25 y de los proyectos 01-10. No mide tiempo invertido ni contenidos recorridos: cada celda describe una acción observable y el artefacto que la demuestra.

## Niveles

| Nivel | Nombre | Pregunta que responde |
|---|---|---|
| N1 | Reconocer | ¿Identifico el concepto en código ajeno? |
| N2 | Reproducir | ¿Construyo el mismo comportamiento con una guía? |
| N3 | Detectar | ¿Encuentro el defecto sin que me digan dónde está? |
| N4 | Decidir | ¿Elijo entre alternativas y justifico la consecuencia? |
| N5 | Transferir | ¿Aplico la idea en otro contexto sin copiar la solución? |

El orden N1 → N5 va de menor a mayor autonomía y se mantiene en todas las filas. La evidencia de N1 y N2 ya existe en el repositorio, la de N3 se apoya en los ocho casos de `maestria/deteccion/` y la de N4 en los tres ejercicios de `maestria/ambiguedad/`. La de N5 sigue reservada a `maestria-flutter`. Además, los ejes de IA y de modelado registran detección y decisión sobre restricciones de generación y sobre producción de diagramas, sin sustituir las evidencias N1-N5. Mientras un verificador no exista, `maestria/progreso.dart` marca la evidencia como **pendiente**, no como fallo; un verificador presente que no supera su criterio cuenta como **no superada**.

## Matriz

| ID | Competencia | Temas | N1 — Reconocer | N2 — Reproducir | N3 — Detectar | N4 — Decidir | N5 — Transferir |
|---|---|---|---|---|---|---|---|
| C01 | Clases y objetos | `modules/01`, `practicas/01` | Identifica la clase, sus campos y los objetos creados en el ejemplo. *(demo: `modules/01-clases-objetos/ejemplo.dart`)* | Declara una clase equivalente y crea dos instancias con estado distinto. *(solución: `practicas/01-clases-objetos/solucion.dart`)* | Detecta una copia que comparte con el original una lista mutable. *(caso 05: `maestria/deteccion/casos/05-copia-superficial/verificar.dart`)* | Ejercicio 01: la decisión sobre el tipo que expone el resultado justifica clase frente a registro. *(ejercicio 01: `maestria/ambiguedad/01-biblioteca-moneda/verificar.dart`)* | Traslada el modelo a otro dominio del paquete Flutter sin cambiar su forma. *(transferencia: `maestria/flutter/verificar.dart`)* |
| C02 | Encapsulamiento | `modules/02`, `practicas/02` | Identifica qué miembros son públicos y cuáles están ocultos. *(demo: `modules/02-encapsulamiento/ejemplo.dart`)* | Expone solo los getters necesarios y mantiene los campos privados. *(solución: `practicas/02-encapsulamiento/solucion.dart`)* | Detecta una copia que comparte con el original una lista mutable. *(caso 05: `maestria/deteccion/casos/05-copia-superficial/verificar.dart`)* | Ejercicio 01: la decisión protege el importe original con privacidad o validación. *(ejercicio 01: `maestria/ambiguedad/01-biblioteca-moneda/verificar.dart`)* | Aplica la misma frontera a un modelo del paquete Flutter. *(transferencia: `maestria/flutter/verificar.dart`)* |
| C03 | Herencia y polimorfismo | `modules/03`, `modules/04`, `practicas/03`, `practicas/04` | Reconoce la relación `extends` y el método que se comporta distinto en cada subtipo. *(demo: `modules/03-herencia/ejemplo.dart`)* | Escribe una jerarquía y una llamada que resuelve al subtipo correcto. *(solución: `practicas/03-herencia/solucion.dart`)* | Detecta un subtipo que altera el contrato de la clase base al redefinir sus setters. *(caso 02: `maestria/deteccion/casos/02-sustitucion-lsp/verificar.dart`)* | Ejercicio 03: la decisión evita una jerarquía nueva para el registro de aprobaciones. *(ejercicio 03: `maestria/ambiguedad/03-capstone-auditoria/verificar.dart`)* | Reutiliza la jerarquía en el caso de uso Flutter con un subtipo nuevo. *(transferencia: `maestria/flutter/verificar.dart`)* |
| C04 | Abstracción e interfaces | `modules/05`, `modules/07`, `practicas/05`, `practicas/07` | Identifica el contrato y sus implementaciones en el ejemplo. *(demo: `modules/05-abstraccion-interfaces/ejemplo.dart`)* | Implementa una interfaz implícita y una jerarquía `sealed` equivalente. *(solución: `practicas/05-abstraccion-interfaces/solucion.dart`)* | Detecta un subtipo que altera el contrato de la clase base al redefinir sus setters. *(caso 02: `maestria/deteccion/casos/02-sustitucion-lsp/verificar.dart`)* | Ejercicio 03: la decisión define el puerto de persistencia del registro. *(ejercicio 03: `maestria/ambiguedad/03-capstone-auditoria/verificar.dart`)* | Sustituye la abstracción por un puerto en el caso de uso Flutter. *(transferencia: `maestria/flutter/verificar.dart`)* |
| C05 | Mixins y extensiones | `modules/06`, `practicas/06` | Reconoce un `mixin`, su restricción `on` y un método añadido por extensión. *(demo: `modules/06-mixins-y-extensions/ejemplo.dart`)* | Compone un mixin con `on` y extiende un tipo sin modificarlo. *(test: `test/practicas/reto_06_mixins_extensions_test.dart`)* | Detecta un subtipo que altera el contrato de la clase base al redefinir sus setters. *(caso 02: `maestria/deteccion/casos/02-sustitucion-lsp/verificar.dart`)* | Ejercicio 03: la decisión reutiliza la API pública sin extender el dominio. *(ejercicio 03: `maestria/ambiguedad/03-capstone-auditoria/verificar.dart`)* | Reutiliza la extensión en el modelo Flutter sin duplicarla. *(transferencia: `maestria/flutter/verificar.dart`)* |
| C06 | Genéricos y colecciones | `modules/08`, `modules/16`, `practicas/08`, `practicas/16` | Identifica el parámetro de tipo y la operación que lo conserva. *(demo: `modules/08-generics-y-colecciones/ejemplo.dart`)* | Escribe una clase genérica con bounds y una factory parametrizada. *(test: `test/practicas/reto_08_generics_colecciones_test.dart`)* | Detecta una copia que comparte con el original una lista mutable. *(caso 05: `maestria/deteccion/casos/05-copia-superficial/verificar.dart`)* | Ejercicio 02: la decisión elige la colección que representa la cobertura ampliada. *(ejercicio 02: `maestria/ambiguedad/02-tarifas-cobertura/verificar.dart`)* | Aplica el mismo contenedor tipado a una lista de la pantalla Flutter. *(transferencia: `maestria/flutter/verificar.dart`)* |
| C07 | Composición y SOLID | `modules/09`, `practicas/09` | Reconoce una clase que delega en colaboradores en lugar de heredarlos. *(demo: `modules/09-composicion-y-solid/ejemplo.dart`)* | Separa dos responsabilidades y entrega una dependencia por constructor. *(test: `test/practicas/reto_09_composicion_solid_test.dart`)* | Detecta una dependencia de `dart:io` dentro del dominio. *(caso 07: `maestria/deteccion/casos/07-dependencia-infraestructura/verificar.dart`)* | Ejercicio 02: la decisión delega en el servicio original y documenta la consecuencia. *(ejercicio 02: `maestria/ambiguedad/02-tarifas-cobertura/verificar.dart`)* | Compone los mismos colaboradores en el widget que consume el caso de uso. *(transferencia: `maestria/flutter/verificar.dart`)* |
| C08 | Patrones de diseño | `modules/10`, `modules/25`, `practicas/10`, `practicas/25` | Reconoce factory, strategy, observer, builder o decorator en el código. *(demo: `modules/10-patrones-diseno/ejemplo.dart`)* | Implementa un patrón y comprueba su comportamiento con el test del reto. *(test: `test/practicas/reto_10_patrones_diseno_test.dart`)* | Detecta una suscripción que permanece abierta después de detener el monitor. *(caso 04: `maestria/deteccion/casos/04-suscripcion-stream/verificar.dart`)* | Ejercicio 02: la decisión justifica no modificar el enum y usar una fachada. *(ejercicio 02: `maestria/ambiguedad/02-tarifas-cobertura/verificar.dart`)* | Traslada el patrón al paquete Flutter manteniendo su contrato. *(transferencia: `maestria/flutter/verificar.dart`)* |
| C09 | Tipos de dominio | `modules/11`, `modules/15`, `modules/21`, `practicas/11`, `practicas/15`, `practicas/21` | Identifica un enum con comportamiento, un record y un extension type. *(demo: `modules/11-enums-records-pattern-matching/ejemplo.dart`)* | Modela un valor con pattern matching, operador o newtype. *(test: `test/practicas/reto_11_enums_records_patterns_test.dart`)* | Detecta un constructor público que permite un estado prohibido por la regla de negocio. *(caso 06: `maestria/deteccion/casos/06-constructor-sin-validacion/verificar.dart`)* | Ejercicio 01: la decisión fija el tipo de valor usado para cada moneda. *(ejercicio 01: `maestria/ambiguedad/01-biblioteca-moneda/verificar.dart`)* | Usa el mismo tipo de dominio en el estado de la pantalla Flutter. *(transferencia: `maestria/flutter/verificar.dart`)* |
| C10 | Nulidad y errores como valores | `modules/12`, `modules/24`, `practicas/12`, `practicas/24` | Reconoce un `Result`, un smart constructor y una rama de error explícita. *(demo: `modules/12-null-safety-y-errores/ejemplo.dart`)* | Devuelve fallos como datos y valida un invariante en el constructor. *(test: `test/practicas/reto_12_null_safety_errores_test.dart`)* | Detecta un operador `!` que lanza al recibir un valor anulable. *(caso 08: `maestria/deteccion/casos/08-valor-anulable/verificar.dart`)* | Ejercicio 02: la decisión modela la zona excluida como `Err` y no como excepción. *(ejercicio 02: `maestria/ambiguedad/02-tarifas-cobertura/verificar.dart`)* | Maneja el mismo `Result` en la capa de presentación Flutter. *(transferencia: `maestria/flutter/verificar.dart`)* |
| C11 | Asincronía y concurrencia | `modules/13`, `modules/17`, `modules/18`, `practicas/13`, `practicas/17`, `practicas/18` | Identifica `async`/`await`, un `Stream` y un `Isolate.run`. *(demo: `modules/13-async-streams/ejemplo.dart`)* | Compone futures y transforma un stream con el contrato del reto. *(test: `test/practicas/reto_13_async_streams_test.dart`)* | Detecta una suscripción que permanece abierta después de detener el monitor. *(caso 04: `maestria/deteccion/casos/04-suscripcion-stream/verificar.dart`)* | Ejercicio 02: la decisión mantiene el cálculo determinista y sin E/S al ampliar la cobertura. *(ejercicio 02: `maestria/ambiguedad/02-tarifas-cobertura/verificar.dart`)* | Consume el mismo stream desde un widget sin filtrar el estado. *(transferencia: `maestria/flutter/verificar.dart`)* |
| C12 | Igualdad e inmutabilidad | `modules/14`, `practicas/14` | Reconoce `==`, `hashCode`, `copyWith` y un campo final. *(demo: `modules/14-igualdad-inmutabilidad-value-objects/ejemplo.dart`)* | Implementa un value object inmutable con igualdad estructural. *(test: `test/practicas/reto_14_igualdad_inmutabilidad_test.dart`)* | Detecta una igualdad que no mantiene coherente el código hash y rompe el contrato de los conjuntos. *(caso 01: `maestria/deteccion/casos/01-igualdad-sin-hashcode/verificar.dart`)* | Ejercicio 01: la decisión nombra los campos que identifican el importe convertido. *(ejercicio 01: `maestria/ambiguedad/01-biblioteca-moneda/verificar.dart`)* | Usa el mismo value object como estado inmutable en Flutter. *(transferencia: `maestria/flutter/verificar.dart`)* |
| C13 | Serialización JSON | `modules/19`, `practicas/19` | Identifica `fromJson`, `toJson` y el discriminador de un tipo sellado. *(demo: `modules/19-serializacion-json/ejemplo.dart`)* | Serializa y deserializa un tipo sellado validando los datos de entrada. *(test: `test/practicas/reto_19_serializacion_json_test.dart`)* | Detecta un constructor público que permite un estado prohibido por la regla de negocio. *(caso 06: `maestria/deteccion/casos/06-constructor-sin-validacion/verificar.dart`)* | Ejercicio 01: la decisión conserva el importe original al exponer el convertido. *(ejercicio 01: `maestria/ambiguedad/01-biblioteca-moneda/verificar.dart`)* | Aplica el mismo adapter a la persistencia local del paquete Flutter. *(transferencia: `maestria/flutter/verificar.dart`)* |
| C14 | Testing y dobles de prueba | `modules/20`, `practicas/20` | Reconoce un fake, un stub y una aserción que especifica comportamiento. *(demo: `modules/20-testing-y-dobles-de-prueba/ejemplo.dart`)* | Escribe un test con un doble manual que cubre el contrato del reto. *(test: `test/practicas/reto_20_testing_test.dart`)* | Detecta una igualdad que no mantiene coherente el código hash y rompe el contrato de los conjuntos. *(caso 01: `maestria/deteccion/casos/01-igualdad-sin-hashcode/verificar.dart`)* | Ejercicio 03: la decisión elige `AlmacenEnMemoria` como doble del registro. *(ejercicio 03: `maestria/ambiguedad/03-capstone-auditoria/verificar.dart`)* | Traslada el test al widget del paquete Flutter con el mismo doble. *(transferencia: `maestria/flutter/verificar.dart`)* |
| C15 | Inyección y arquitectura por capas | `modules/22`, `modules/23`, `practicas/22`, `practicas/23` | Identifica el composition root, un puerto y su adaptador. *(demo: `modules/22-inyeccion-dependencias-composicion/ejemplo.dart`)* | Conecta un caso de uso con dos adaptadores sustituibles. *(test: `test/practicas/reto_22_di_composicion_test.dart`)* | Detecta una dependencia de `dart:io` dentro del dominio. *(caso 07: `maestria/deteccion/casos/07-dependencia-infraestructura/verificar.dart`)* | Ejercicio 02: la decisión inyecta la configuración de cobertura en la fachada. *(ejercicio 02: `maestria/ambiguedad/02-tarifas-cobertura/verificar.dart`)* | Monta el mismo composition root en el arranque de la app Flutter. *(transferencia: `maestria/flutter/verificar.dart`)* |
| C16 | Dominio aplicado I | `proyectos/01`, `proyectos/02`, `proyectos/03` | Reconoce value objects, estados y repositorios en el proyecto 01. *(demo: `proyectos/01-sistema-biblioteca/solucion/biblioteca.dart`)* | Completa un caso de uso del proyecto 01 y lo contrasta con su test. *(test: `test/proyectos/proyecto_01_biblioteca_test.dart`)* | Detecta un constructor público que permite un estado prohibido por la regla de negocio. *(caso 06: `maestria/deteccion/casos/06-constructor-sin-validacion/verificar.dart`)* | Ejercicio 01: la decisión sitúa la conversión de moneda fuera de la política de multas. *(ejercicio 01: `maestria/ambiguedad/01-biblioteca-moneda/verificar.dart`)* | Implementa el mismo caso de uso en el paquete Flutter. *(transferencia: `maestria/flutter/verificar.dart`)* |
| C17 | Integración avanzada | `proyectos/04`, `proyectos/05`, `proyectos/06` | Identifica rangos, idempotencia, backpressure y capas en los proyectos 04-06. *(demo: `proyectos/04-motor-reservas/solucion/reservas.dart`)* | Completa el proyecto 04 y verifica solapamientos con su test. *(test: `test/proyectos/proyecto_04_reservas_test.dart`)* | Detecta una regla que toma el tiempo del sistema en lugar de la fecha recibida. *(caso 03: `maestria/deteccion/casos/03-reloj-oculto-dominio/verificar.dart`)* | Ejercicio 03: la decisión de capas queda registrada como ADR breve. *(ejercicio 03: `maestria/ambiguedad/03-capstone-auditoria/verificar.dart`)* | Traslada la decisión de capas al paquete Flutter. *(transferencia: `maestria/flutter/verificar.dart`)* |
| C18 | Arquitectura aplicada | `proyectos/07`, `proyectos/08`, `proyectos/09`, `proyectos/10` | Reconoce puertos, especificaciones, smells y fitness test en los proyectos 07-10. *(demo: `proyectos/07-servicio-suscripciones/solucion/suscripciones.dart`)* | Completa el proyecto 07 y pasa su verificador de starter. *(test: `test/proyectos/proyecto_07_suscripciones_test.dart`)* | Detecta una regla que toma el tiempo del sistema en lugar de la fecha recibida. *(caso 03: `maestria/deteccion/casos/03-reloj-oculto-dominio/verificar.dart`)* | Ejercicio 03: la decisión de auditoría respeta el fitness test de arquitectura. *(ejercicio 03: `maestria/ambiguedad/03-capstone-auditoria/verificar.dart`)* | Replica la arquitectura completa en el paquete Flutter sin portar dudas. *(transferencia: `maestria/flutter/verificar.dart`)* |

## Restricciones con IA

El eje IA no sustituye a los niveles N1-N5: añade una comprobación de detección y decisión sobre el contrato que se escribiría antes de pedir código. Cada kata se registra con un verificador que cubre N3 y N4 de la competencia vinculada.

| Kata | Competencia | N3 — Detectar | N4 — Decidir |
|---|---|---|---|
| `01-dependencia-infraestructura` | C15 | Declara la invariante de frontera sin parchear el código. *(kata 01: `maestria/ia/katas/01-dependencia-infraestructura/verificar.dart`)* | Completa el contrato y el checklist de decisión con su consecuencia. *(kata 01: `maestria/ia/katas/01-dependencia-infraestructura/verificar.dart`)* |
| `02-reloj-oculto` | C17 | Identifica la invariante temporal del resultado observado. *(kata 02: `maestria/ia/katas/02-reloj-oculto/verificar.dart`)* | Justifica la alternativa descartada y cuándo no aplicar la regla. *(kata 02: `maestria/ia/katas/02-reloj-oculto/verificar.dart`)* |
| `03-valor-constructor-publico` | C12 | Detecta qué invariante del value object se incumple. *(kata 03: `maestria/ia/katas/03-valor-constructor-publico/verificar.dart`)* | Decide la frontera de validación y describe su consecuencia. *(kata 03: `maestria/ia/katas/03-valor-constructor-publico/verificar.dart`)* |
| `04-decision-incompleta` | C09 | Detecta la variante que queda sin respuesta. *(kata 04: `maestria/ia/katas/04-decision-incompleta/verificar.dart`)* | Justifica la decisión exhaustiva frente al campo opcional. *(kata 04: `maestria/ia/katas/04-decision-incompleta/verificar.dart`)* |

## Modelado desde requisitos

El eje de modelado tampoco sustituye a N1-N5: registra la producción de un modelo verificable con trazabilidad hasta el API y el test. Cada ejercicio se registra con un verificador que cubre N3 y N4 de la competencia vinculada.

| Ejercicio | Competencia | N3 — Detectar | N4 — Decidir |
|---|---|---|---|
| `01-clases-suscripcion` | C01 | Declara los tipos y relaciones que satisfacen los requisitos. *(ejercicio 01: `maestria/modelado/ejercicios/01-clases-suscripcion/verificar.dart`)* | Completa la trazabilidad hasta el símbolo del API y el test. *(ejercicio 01: `maestria/modelado/ejercicios/01-clases-suscripcion/verificar.dart`)* |
| `02-secuencia-suscripcion` | C17 | Declara los mensajes del flujo de alta y sus ramas. *(ejercicio 02: `maestria/modelado/ejercicios/02-secuencia-suscripcion/verificar.dart`)* | Vincula cada mensaje al colaborador y al test del proyecto. *(ejercicio 02: `maestria/modelado/ejercicios/02-secuencia-suscripcion/verificar.dart`)* |
| `03-estados-suscripcion` | C09 | Detecta los estados y transiciones del ciclo de vida. *(ejercicio 03: `maestria/modelado/ejercicios/03-estados-suscripcion/verificar.dart`)* | Decide qué transiciones son explícitas y cómo se trazan al API. *(ejercicio 03: `maestria/modelado/ejercicios/03-estados-suscripcion/verificar.dart`)* |
| `04-flujo-arquitectura` | C18 | Detecta la dirección incorrecta de dependencias en el flujo. *(ejercicio 04: `maestria/modelado/ejercicios/04-flujo-arquitectura/verificar.dart`)* | Decide un flujo que respete la regla y lo vincula al fitness test. *(ejercicio 04: `maestria/modelado/ejercicios/04-flujo-arquitectura/verificar.dart`)* |

## Cobertura de la ruta

Cada tema de `docs/RUTA-EXTENDIDA.md` y de `docs/PROYECTOS-EXTENDIDOS.md`, y cada módulo y proyecto de la ruta base, aparece en al menos una fila de la matriz.

| Tema | Competencia |
|---|---|
| `modules/01-clases-objetos` | C01 |
| `modules/02-encapsulamiento` | C02 |
| `modules/03-herencia` | C03 |
| `modules/04-polimorfismo` | C03 |
| `modules/05-abstraccion-interfaces` | C04 |
| `modules/06-mixins-y-extensions` | C05 |
| `modules/07-clases-abstractas-sealed` | C04 |
| `modules/08-generics-y-colecciones` | C06 |
| `modules/09-composicion-y-solid` | C07 |
| `modules/10-patrones-diseno` | C08 |
| `modules/11-enums-records-pattern-matching` | C09 |
| `modules/12-null-safety-y-errores` | C10 |
| `modules/13-async-streams` | C11 |
| `modules/14-igualdad-inmutabilidad-value-objects` | C12 |
| `modules/15-operadores-y-clases-callable` | C09 |
| `modules/16-genericos-avanzados` | C06 |
| `modules/17-streams-avanzados` | C11 |
| `modules/18-isolates-concurrencia` | C11 |
| `modules/19-serializacion-json` | C13 |
| `modules/20-testing-y-dobles-de-prueba` | C14 |
| `modules/21-extension-types-seguridad-tipos` | C09 |
| `modules/22-inyeccion-dependencias-composicion` | C15 |
| `modules/23-arquitectura-capas-puertos-adaptadores` | C15 |
| `modules/24-errores-como-valores-invariantes` | C10 |
| `modules/25-patrones-estructurales-comportamiento` | C08 |
| `proyectos/01-sistema-biblioteca` | C16 |
| `proyectos/02-checkout-ecommerce` | C16 |
| `proyectos/03-kanban-reactivo` | C16 |
| `proyectos/04-motor-reservas` | C17 |
| `proyectos/05-procesador-pedidos` | C17 |
| `proyectos/06-capstone-guiado` | C17 |
| `proyectos/07-servicio-suscripciones` | C18 |
| `proyectos/08-motor-tarifas-envio` | C18 |
| `proyectos/09-rescate-codigo-legacy` | C18 |
| `proyectos/10-capstone-arquitectura` | C18 |

## Cómo leer la evidencia

- **Demo ejecutable** (`modules/` o `proyectos/`): el ejemplo de referencia corre y muestra el concepto.
- **Test existente** (`test/`): el contrato del repositorio valida la solución de referencia o tu entrega.
- **Caso de detección**: verificador propio en `maestria/deteccion/casos/`; exige respuesta completa y parche corregido.
- **Decisión**: verificador propio en `maestria/ambiguedad/`; exige tres preguntas, un ADR con tres apartados y el nuevo comportamiento sin romper el contrato del proyecto anclado.
- **Restricciones con IA**: verificador propio en `maestria/ia/katas/`; exige contrato con cuatro apartados, identificación de la invariante y checklist de decisión, sin editar el código generado. Se informa en una sección separada del eje N1-N5.
- **Modelado**: verificador propio en `maestria/modelado/ejercicios/`; exige diagrama Mermaid, elementos del manifiesto, símbolos presentes en el API y trazabilidad sin celdas vacías. Se informa en una sección separada del eje N1-N5.
- **Transferencia**: verificador propio en `maestria/flutter/verificar.dart`; exige tres estados observables, mensaje del fallo y repositorio inyectado sin imports de E/S. Si falta Flutter SDK se informa como pendiente; un verificador presente que devuelve otro código de salida cuenta como evidencia no superada.

Para ver el estado actual:

```bash
dart run maestria/progreso.dart
```
