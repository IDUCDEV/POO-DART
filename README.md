# Dart POO Lab

Repositorio de estudio para aprender y practicar **Programación Orientada a Objetos (POO)** en Dart.  
No es una app/CLI interactiva: es una colección de módulos con ejemplos ejecutables y un espacio para prácticas.

## Prerrequisito

- [Dart SDK](https://dart.dev/get-dart) instalado (>= 3.3.0).
- [Flutter SDK](https://docs.flutter.dev/get-started/install) **opcional**: solo para el último paso, `maestria/flutter/`.

Verifica la instalación:

```bash
dart --version
# Solo si vas a trabajar en el paso 16:
flutter --version
```

## Estructura

```text
.
├── modules/                  # Módulos de aprendizaje (concepto + diagrama + ejemplo)
│   ├── 01-clases-objetos/
│   │   ├── README.md
│   │   └── ejemplo.dart
│   ├── ... (02-05 fundamentos)
│   ├── 06-mixins-y-extensions/
│   ├── 07-clases-abstractas-sealed/
│   ├── 08-generics-y-colecciones/
│   ├── 09-composicion-y-solid/
│   ├── 10-patrones-diseno/
│   ├── 11-enums-records-pattern-matching/
│   ├── 12-null-safety-y-errores/
│   ├── 13-async-streams/
│   ├── 14-igualdad-inmutabilidad-value-objects/
│   ├── 15-operadores-y-clases-callable/
│   ├── 16-genericos-avanzados/
│   ├── 17-streams-avanzados/
│   ├── 18-isolates-concurrencia/
│   ├── 19-serializacion-json/
│   ├── 20-testing-y-dobles-de-prueba/
│   ├── 21-extension-types-seguridad-tipos/
│   └── ... (22-25: ruta extendida)
├── practicas/                # Retos por módulo (enunciado + solución de referencia)
│   ├── 01-clases-objetos/
│   │   ├── reto.md
│   │   └── solucion.dart
│   └── ... (misma convención para 02-25)
├── proyectos/                # Tier aplicado: proyectos integradores
│   ├── 01-sistema-biblioteca/
│   │   ├── enunciado.md
│   │   ├── rubrica.md
│   │   ├── starter/
│   │   └── solucion/
│   └── ... (06 proyectos base + 07-10 extendidos)
├── lib/                      # Código importable (prácticas + proyectos de referencia)
│   ├── practicas/
│   └── proyectos/
├── test/                     # Tests automatizados (prácticas y proyectos)
│   ├── practicas/
│   └── proyectos/
├── maestria/                 # Tier de maestría: detección, decisión, IA, modelado y transferencia
│   ├── COMPETENCIAS.md
│   ├── evidencia.json
│   ├── progreso.dart
│   ├── deteccion/
│   ├── ambiguedad/
│   ├── ia/
│   ├── modelado/
│   ├── flutter/              # Paquete anidado; se prueba con flutter test
│   └── _referencia/          # Soluciones aisladas: no leer antes de resolver
├── docs/                     # Guías: ruta extendida, proyectos extendidos y maestría
├── openspec/                 # Specs e historial de cambios (opcional para estudiar)
├── analysis_options.yaml
├── pubspec.yaml
└── README.md
```

## Convención de nombres

- Directorios numerados con prefijo de dos dígitos + nombre en `kebab-case`: `NN-tema`.
- El mismo identificador se usa en `modules/` y en `practicas/` para vincular cada reto con su módulo.
- Módulo mínimo: `README.md` (explicación + diagrama ASCII/Mermaid) y `ejemplo.dart`.
- En `maestria/`, casos, katas y ejercicios mantienen el prefijo `NN-nombre`; las soluciones viven aisladas en `maestria/_referencia/`.

## Cómo ejecutar un ejemplo

Desde la raíz del repositorio:

```bash
dart run modules/01-clases-objetos/ejemplo.dart
```

Cambia la ruta por el módulo que quieras explorar.

## Ruta de aprendizaje

### Ruta recomendada si empiezas desde cero

1. **Módulos 01-05** — fundamentos: clases, encapsulamiento, herencia, polimorfismo y abstracción. [x]
2. **Prácticas 01-05** — haz primero tu intento y después compara con `solucion.dart`. [x]
3. **Módulos 06-13** — mixins, `sealed`, generics, SOLID, patrones, records, null safety y async.
4. **Prácticas 06-13** — resuelve cada reto antes de mirar `solucion.dart`.
5. **Proyectos 01-03** — integración de la base.
6. **Módulos 14-21** — value objects, operadores, genéricos avanzados, streams, isolates, JSON, testing y extension types.
7. **Prácticas 14-21** — aplica cada concepto con su reto antes de pasar a los proyectos.
8. **Proyectos 04-06** — integración avanzada.
9. **Módulos 22-25 y sus prácticas** — arquitectura, puertos, `Result` y patrones. Ver [`docs/RUTA-EXTENDIDA.md`](docs/RUTA-EXTENDIDA.md).
10. **Proyectos 07-10** — el tier aplicado final. Ver [`docs/PROYECTOS-EXTENDIDOS.md`](docs/PROYECTOS-EXTENDIDOS.md).
11. **Mide tu nivel** — abre `maestria/COMPETENCIAS.md` y ejecuta `dart run maestria/progreso.dart`.
12. **Detección (N3)** — ocho casos en `maestria/deteccion/`.
13. **Decisión (N4)** — tres ejercicios en `maestria/ambiguedad/`.
14. **Restricciones con IA** — cuatro katas en `maestria/ia/`; es un eje aparte, no sustituye N1-N5.
15. **Modelado desde requisitos** — cuatro diagramas en `maestria/modelado/`; también es un eje aparte.
16. **Transferencia a Flutter (N5)** — `maestria/flutter/`; requiere Flutter SDK y es el único paso opcional.

Si ya dominas los fundamentos, puedes empezar directamente en el paso 3. Si ya terminaste los proyectos, empieza en el 11.

Con solo Dart SDK la ruta termina en el paso 15; el 16 es opcional. La guía completa de este tier está en [`docs/MAESTRIA.md`](docs/MAESTRIA.md).

### Fundamentos (01-05)
- `01-clases-objetos`
- `02-encapsulamiento`
- `03-herencia`
- `04-polimorfismo`
- `05-abstraccion-interfaces`

### Nivel medio-avanzado (06-13)
- `06-mixins-y-extensions` — mixins (`on`) y extensions
- `07-clases-abstractas-sealed` — clases abstractas avanzadas, interfaces implícitas y `sealed`
- `08-generics-y-colecciones` — generics y colecciones/iterables
- `09-composicion-y-solid` — composición vs herencia y principios SOLID
- `10-patrones-diseno` — factory, strategy y observer
- `11-enums-records-pattern-matching` — enums con comportamiento, records y pattern matching
- `12-null-safety-y-errores` — null safety en profundidad y manejo de errores/excepciones
- `13-async-streams` — Future, async/await y Streams

### Avanzado (14-21)
- `14-igualdad-inmutabilidad-value-objects` — `==`/`hashCode`, inmutabilidad, `copyWith`, `Comparable` y value objects
- `15-operadores-y-clases-callable` — sobrecarga de operadores y `call()`
- `16-genericos-avanzados` — bounds, métodos/typedefs genéricos, covarianza y factories genéricas
- `17-streams-avanzados` — `StreamController`, `transform`, errores, `Completer` y `Future.wait`
- `18-isolates-concurrencia` — `Isolate.run`, `Isolate.spawn` y paso de mensajes
- `19-serializacion-json` — `fromJson`/`toJson`, JSON polimórfico con `sealed` y validación
- `20-testing-y-dobles-de-prueba` — matchers, TDD y fakes/stubs/spies manuales
- `21-extension-types-seguridad-tipos` — extension types y newtype para tipos de dominio

### Aplicado (proyectos)
- `01-sistema-biblioteca` — dominio, value objects, estados, repositories y JSON
- `02-checkout-ecommerce` — `Dinero`, estrategias de descuento, eventos y checkout reactivo
- `03-kanban-reactivo` — command pattern con undo/redo, streams y persistencia
- `04-motor-reservas` — rangos de fechas, solapamientos, precios e idempotencia
- `05-procesador-pedidos` — cola con backpressure, isolates y reportes
- `06-capstone-guiado` — diseño desde cero con diagramas, ADR e implementación por capas

Los proyectos `07-10` se detallan en [`docs/PROYECTOS-EXTENDIDOS.md`](docs/PROYECTOS-EXTENDIDOS.md).

## Prácticas

1. Lee el `README.md` del módulo correspondiente en `modules/`.
2. Abre el enunciado en `practicas/<NN-tema>/reto.md`.
3. Revisa/ejecuta la solución de referencia en `practicas/<NN-tema>/solucion.dart` (las prácticas 06-25 incluyen solución de referencia completa y verificable).
4. En las prácticas 22-25, implementa tu solución en `entrega.dart` y valídala con el verificador:

```bash
dart run practicas/22-inyeccion-dependencias-composicion/verificar_entrega.dart
```

5. Ejecuta tu solución o la referencia:

```bash
dart run practicas/06-mixins-y-extensions/solucion.dart
```

## Proyectos aplicados

1. Lee el `enunciado.md` del proyecto en `proyectos/<NN-nombre>/`.
2. Estudia los diagramas Mermaid y los criterios de aceptación.
3. Implementa partiendo de `starter/` guiándote por la rúbrica.
4. Compara con `solucion/` y con la API de referencia en `lib/proyectos/`.
5. En los proyectos 07, 08 y 10, valida tu starter con `dart run proyectos/<NN-nombre>/starter/verificar_starter.dart`. El proyecto 09 se valida con el test de contrato.
6. Ejecuta la demo de referencia:

```bash
dart run proyectos/01-sistema-biblioteca/solucion/biblioteca.dart
```

## Tier de maestría

Esta parte responde a «¿qué dominio de verdad tengo?»: mide comportamientos observables con la matriz N1-N5 y dos ejes adicionales, IA y modelado. No sustituye a los módulos ni a los proyectos: se apoya en ellos. Las pistas son escalonadas y las soluciones están aisladas en `maestria/_referencia/`; los verificadores no las leen. Guía completa: [`docs/MAESTRIA.md`](docs/MAESTRIA.md).

```bash
dart run maestria/progreso.dart
dart run maestria/progreso.dart --validar
```

## Verificación automática (prácticas 06-25 y proyectos 01-10)

```bash
dart pub get
dart analyze
dart test
```

- `lib/practicas/` y `lib/proyectos/` contienen código importable usado por los tests.
- `test/practicas/` valida el comportamiento esperado de los retos 06-25.
- `test/proyectos/` valida el comportamiento de los proyectos aplicados 01-10.
- Los módulos/prácticas 01-05 se mantienen como base y no requieren cambios para esta verificación.
- El tier de maestría no entra en `dart test`: tiene verificadores propios que se ejecutan a mano.

### Verificadores fuera de `dart test`

Los starters y entregas se validan con scripts que devuelven código de salida 0/1:

```bash
dart run practicas/22-inyeccion-dependencias-composicion/verificar_entrega.dart
dart run proyectos/07-servicio-suscripciones/starter/verificar_starter.dart
dart run maestria/deteccion/verificar.dart
dart run maestria/ambiguedad/verificar.dart
dart run maestria/modelado/verificar_guia.dart
dart run maestria/ia/verificar_checklist.dart
dart run maestria/flutter/verificar.dart
```

- `practicas/22-25/verificar_entrega.dart` comprueba `entrega.dart`.
- `proyectos/07,08,10/starter/verificar_starter.dart` comprueba el starter del estudiante.
- El proyecto 09 no tiene verificador: se valida con el test de contrato.
- Los verificadores de `maestria/` comprueban detección, decisión, modelado, IA y transferencia; devuelven 0/1 y no muestran la solución.
- `maestria/flutter/verificar.dart` se lanza desde la raíz, pero `flutter analyze` y `flutter test` se ejecutan dentro de `maestria/flutter/`. `dart test` en la raíz no descubre los tests de ese paquete anidado.
- Estos scripts no forman parte de `dart test`; se ejecutan a mano cuando quieras comprobar tu entrega.
