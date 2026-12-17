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

El orden N1 → N5 va de menor a mayor autonomía y se mantiene en todas las filas. La evidencia de N1 y N2 ya existe en el repositorio; la de N3, N4 y N5 está reservada a los cambios `maestria-deteccion`, `maestria-ambiguedad` y `maestria-flutter`. Mientras esos verificadores no existan, `maestria/progreso.dart` marca la evidencia como **pendiente**, no como fallo.

## Matriz

| ID | Competencia | Temas | N1 — Reconocer | N2 — Reproducir | N3 — Detectar | N4 — Decidir | N5 — Transferir |
|---|---|---|---|---|---|---|---|
| C01 | Clases y objetos | `modules/01`, `practicas/01` | Identifica la clase, sus campos y los objetos creados en el ejemplo. *(demo: `modules/01-clases-objetos/ejemplo.dart`)* | Declara una clase equivalente y crea dos instancias con estado distinto. *(solución: `practicas/01-clases-objetos/solucion.dart`)* | Señala un objeto con estado inválido y nombra el campo que lo permite. *(kata: `maestria/deteccion/verificar.dart`)* | Justifica cuándo modelar un dato como clase y cuándo como record. *(decisión: `maestria/ambiguedad/verificar.dart`)* | Traslada el modelo a otro dominio del paquete Flutter sin cambiar su forma. *(transferencia: `maestria/flutter/verificar.dart`)* |
| C02 | Encapsulamiento | `modules/02`, `practicas/02` | Identifica qué miembros son públicos y cuáles están ocultos. *(demo: `modules/02-encapsulamiento/ejemplo.dart`)* | Expone solo los getters necesarios y mantiene los campos privados. *(solución: `practicas/02-encapsulamiento/solucion.dart`)* | Detecta un campo público que permite un estado que la clase prohíbe. *(kata: `maestria/deteccion/verificar.dart`)* | Decide qué invariante se protege con privacidad y cuál con validación. *(decisión: `maestria/ambiguedad/verificar.dart`)* | Aplica la misma frontera a un modelo del paquete Flutter. *(transferencia: `maestria/flutter/verificar.dart`)* |
| C03 | Herencia y polimorfismo | `modules/03`, `modules/04`, `practicas/03`, `practicas/04` | Reconoce la relación `extends` y el método que se comporta distinto en cada subtipo. *(demo: `modules/03-herencia/ejemplo.dart`)* | Escribe una jerarquía y una llamada que resuelve al subtipo correcto. *(solución: `practicas/03-herencia/solucion.dart`)* | Detecta una jerarquía donde el subtipo rompe el contrato del padre. *(kata: `maestria/deteccion/verificar.dart`)* | Elige composición antes que herencia cuando el comportamiento no es estable. *(decisión: `maestria/ambiguedad/verificar.dart`)* | Reutiliza la jerarquía en el caso de uso Flutter con un subtipo nuevo. *(transferencia: `maestria/flutter/verificar.dart`)* |
| C04 | Abstracción e interfaces | `modules/05`, `modules/07`, `practicas/05`, `practicas/07` | Identifica el contrato y sus implementaciones en el ejemplo. *(demo: `modules/05-abstraccion-interfaces/ejemplo.dart`)* | Implementa una interfaz implícita y una jerarquía `sealed` equivalente. *(solución: `practicas/05-abstraccion-interfaces/solucion.dart`)* | Detecta una implementación que no cubre todos los casos del contrato. *(kata: `maestria/deteccion/verificar.dart`)* | Decide entre `abstract` y `sealed` según quién puede añadir variantes. *(decisión: `maestria/ambiguedad/verificar.dart`)* | Sustituye la abstracción por un puerto en el caso de uso Flutter. *(transferencia: `maestria/flutter/verificar.dart`)* |
| C05 | Mixins y extensiones | `modules/06`, `practicas/06` | Reconoce un `mixin`, su restricción `on` y un método añadido por extensión. *(demo: `modules/06-mixins-y-extensions/ejemplo.dart`)* | Compone un mixin con `on` y extiende un tipo sin modificarlo. *(test: `test/practicas/reto_06_mixins_extensions_test.dart`)* | Detecta un mixin aplicado a un tipo que no cumple su restricción. *(kata: `maestria/deteccion/verificar.dart`)* | Decide entre mixin, extensión y composición para reutilizar código. *(decisión: `maestria/ambiguedad/verificar.dart`)* | Reutiliza la extensión en el modelo Flutter sin duplicarla. *(transferencia: `maestria/flutter/verificar.dart`)* |
| C06 | Genéricos y colecciones | `modules/08`, `modules/16`, `practicas/08`, `practicas/16` | Identifica el parámetro de tipo y la operación que lo conserva. *(demo: `modules/08-generics-y-colecciones/ejemplo.dart`)* | Escribe una clase genérica con bounds y una factory parametrizada. *(test: `test/practicas/reto_08_generics_colecciones_test.dart`)* | Detecta una colección que pierde el tipo al aplicar `cast` o `dynamic`. *(kata: `maestria/deteccion/verificar.dart`)* | Decide cuándo un bound aporta seguridad y cuándo solo añade ruido. *(decisión: `maestria/ambiguedad/verificar.dart`)* | Aplica el mismo contenedor tipado a una lista de la pantalla Flutter. *(transferencia: `maestria/flutter/verificar.dart`)* |
| C07 | Composición y SOLID | `modules/09`, `practicas/09` | Reconoce una clase que delega en colaboradores en lugar de heredarlos. *(demo: `modules/09-composicion-y-solid/ejemplo.dart`)* | Separa dos responsabilidades y entrega una dependencia por constructor. *(test: `test/practicas/reto_09_composicion_solid_test.dart`)* | Detecta una clase con dos razones de cambio y nómbrala. *(kata: `maestria/deteccion/verificar.dart`)* | Decide qué dependencia invertir y qué consecuencia tiene no hacerlo. *(decisión: `maestria/ambiguedad/verificar.dart`)* | Compone los mismos colaboradores en el widget que consume el caso de uso. *(transferencia: `maestria/flutter/verificar.dart`)* |
| C08 | Patrones de diseño | `modules/10`, `modules/25`, `practicas/10`, `practicas/25` | Reconoce factory, strategy, observer, builder o decorator en el código. *(demo: `modules/10-patrones-diseno/ejemplo.dart`)* | Implementa un patrón y comprueba su comportamiento con el test del reto. *(test: `test/practicas/reto_10_patrones_diseno_test.dart`)* | Detecta un patrón aplicado donde una función simple bastaría. *(kata: `maestria/deteccion/verificar.dart`)* | Justifica cuándo **no** aplicar el patrón y qué alternativa descarta. *(decisión: `maestria/ambiguedad/verificar.dart`)* | Traslada el patrón al paquete Flutter manteniendo su contrato. *(transferencia: `maestria/flutter/verificar.dart`)* |
| C09 | Tipos de dominio | `modules/11`, `modules/15`, `modules/21`, `practicas/11`, `practicas/15`, `practicas/21` | Identifica un enum con comportamiento, un record y un extension type. *(demo: `modules/11-enums-records-pattern-matching/ejemplo.dart`)* | Modela un valor con pattern matching, operador o newtype. *(test: `test/practicas/reto_11_enums_records_patterns_test.dart`)* | Detecta un tipo de dominio que mezcla casos con campos opcionales. *(kata: `maestria/deteccion/verificar.dart`)* | Decide entre enum sellado, record y extension type para el mismo valor. *(decisión: `maestria/ambiguedad/verificar.dart`)* | Usa el mismo tipo de dominio en el estado de la pantalla Flutter. *(transferencia: `maestria/flutter/verificar.dart`)* |
| C10 | Nulidad y errores como valores | `modules/12`, `modules/24`, `practicas/12`, `practicas/24` | Reconoce un `Result`, un smart constructor y una rama de error explícita. *(demo: `modules/12-null-safety-y-errores/ejemplo.dart`)* | Devuelve fallos como datos y valida un invariante en el constructor. *(test: `test/practicas/reto_12_null_safety_errores_test.dart`)* | Detecta una excepción que cruza la frontera del dominio. *(kata: `maestria/deteccion/verificar.dart`)* | Decide entre excepción, `Result` y valor nulo según la frontera. *(decisión: `maestria/ambiguedad/verificar.dart`)* | Maneja el mismo `Result` en la capa de presentación Flutter. *(transferencia: `maestria/flutter/verificar.dart`)* |
| C11 | Asincronía y concurrencia | `modules/13`, `modules/17`, `modules/18`, `practicas/13`, `practicas/17`, `practicas/18` | Identifica `async`/`await`, un `Stream` y un `Isolate.run`. *(demo: `modules/13-async-streams/ejemplo.dart`)* | Compone futures y transforma un stream con el contrato del reto. *(test: `test/practicas/reto_13_async_streams_test.dart`)* | Detecta un `Future` sin esperar o un estado que se publica fuera de orden. *(kata: `maestria/deteccion/verificar.dart`)* | Decide entre stream, future e isolate según el costo y el orden. *(decisión: `maestria/ambiguedad/verificar.dart`)* | Consume el mismo stream desde un widget sin filtrar el estado. *(transferencia: `maestria/flutter/verificar.dart`)* |
| C12 | Igualdad e inmutabilidad | `modules/14`, `practicas/14` | Reconoce `==`, `hashCode`, `copyWith` y un campo final. *(demo: `modules/14-igualdad-inmutabilidad-value-objects/ejemplo.dart`)* | Implementa un value object inmutable con igualdad estructural. *(test: `test/practicas/reto_14_igualdad_inmutabilidad_test.dart`)* | Detecta un value object mutable o una igualdad que omite un campo. *(kata: `maestria/deteccion/verificar.dart`)* | Decide qué campos definen la identidad del valor. *(decisión: `maestria/ambiguedad/verificar.dart`)* | Usa el mismo value object como estado inmutable en Flutter. *(transferencia: `maestria/flutter/verificar.dart`)* |
| C13 | Serialización JSON | `modules/19`, `practicas/19` | Identifica `fromJson`, `toJson` y el discriminador de un tipo sellado. *(demo: `modules/19-serializacion-json/ejemplo.dart`)* | Serializa y deserializa un tipo sellado validando los datos de entrada. *(test: `test/practicas/reto_19_serializacion_json_test.dart`)* | Detecta un mapa que acepta un discriminador desconocido sin fallar. *(kata: `maestria/deteccion/verificar.dart`)* | Decide qué errores de JSON se convierten en fallo de dominio. *(decisión: `maestria/ambiguedad/verificar.dart`)* | Aplica el mismo adapter a la persistencia local del paquete Flutter. *(transferencia: `maestria/flutter/verificar.dart`)* |
| C14 | Testing y dobles de prueba | `modules/20`, `practicas/20` | Reconoce un fake, un stub y una aserción que especifica comportamiento. *(demo: `modules/20-testing-y-dobles-de-prueba/ejemplo.dart`)* | Escribe un test con un doble manual que cubre el contrato del reto. *(test: `test/practicas/reto_20_testing_test.dart`)* | Detecta un test que comprueba la implementación en lugar del resultado. *(kata: `maestria/deteccion/verificar.dart`)* | Decide qué colaborador sustituir y qué doble usar. *(decisión: `maestria/ambiguedad/verificar.dart`)* | Traslada el test al widget del paquete Flutter con el mismo doble. *(transferencia: `maestria/flutter/verificar.dart`)* |
| C15 | Inyección y arquitectura por capas | `modules/22`, `modules/23`, `practicas/22`, `practicas/23` | Identifica el composition root, un puerto y su adaptador. *(demo: `modules/22-inyeccion-dependencias-composicion/ejemplo.dart`)* | Conecta un caso de uso con dos adaptadores sustituibles. *(test: `test/practicas/reto_22_di_composicion_test.dart`)* | Detecta una dependencia de dominio hacia infraestructura. *(kata: `maestria/deteccion/verificar.dart`)* | Decide dónde se crea una dependencia y qué rompe esa decisión. *(decisión: `maestria/ambiguedad/verificar.dart`)* | Monta el mismo composition root en el arranque de la app Flutter. *(transferencia: `maestria/flutter/verificar.dart`)* |
| C16 | Dominio aplicado I | `proyectos/01`, `proyectos/02`, `proyectos/03` | Reconoce value objects, estados y repositorios en el proyecto 01. *(demo: `proyectos/01-sistema-biblioteca/solucion/biblioteca.dart`)* | Completa un caso de uso del proyecto 01 y lo contrasta con su test. *(test: `test/proyectos/proyecto_01_biblioteca_test.dart`)* | Detecta una regla de negocio implementada fuera del dominio. *(kata: `maestria/deteccion/verificar.dart`)* | Decide dónde vive una política de descuento o de undo/redo. *(decisión: `maestria/ambiguedad/verificar.dart`)* | Implementa el mismo caso de uso en el paquete Flutter. *(transferencia: `maestria/flutter/verificar.dart`)* |
| C17 | Integración avanzada | `proyectos/04`, `proyectos/05`, `proyectos/06` | Identifica rangos, idempotencia, backpressure y capas en los proyectos 04-06. *(demo: `proyectos/04-motor-reservas/solucion/reservas.dart`)* | Completa el proyecto 04 y verifica solapamientos con su test. *(test: `test/proyectos/proyecto_04_reservas_test.dart`)* | Detecta una operación no idempotente o un range mal cerrado. *(kata: `maestria/deteccion/verificar.dart`)* | Decide la estructura de capas y registra la decisión como ADR. *(decisión: `maestria/ambiguedad/verificar.dart`)* | Traslada la decisión de capas al paquete Flutter. *(transferencia: `maestria/flutter/verificar.dart`)* |
| C18 | Arquitectura aplicada | `proyectos/07`, `proyectos/08`, `proyectos/09`, `proyectos/10` | Reconoce puertos, especificaciones, smells y fitness test en los proyectos 07-10. *(demo: `proyectos/07-servicio-suscripciones/solucion/suscripciones.dart`)* | Completa el proyecto 07 y pasa su verificador de starter. *(test: `test/proyectos/proyecto_07_suscripciones_test.dart`)* | Detecta un reloj oculto o una flecha de dominio a infraestructura. *(kata: `maestria/deteccion/verificar.dart`)* | Justifica una decisión de arquitectura con alternativa y consecuencia. *(decisión: `maestria/ambiguedad/verificar.dart`)* | Replica la arquitectura completa en el paquete Flutter sin portar dudas. *(transferencia: `maestria/flutter/verificar.dart`)* |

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
- **Kata**, **decisión** y **transferencia**: rutas reservadas para los cambios posteriores del tier. Un verificador ausente se informa como pendiente; un verificador presente que devuelve otro código de salida cuenta como evidencia no superada.

Para ver el estado actual:

```bash
dart run maestria/progreso.dart
```
