# Dart POO Lab

Repositorio de estudio para aprender y practicar **Programación Orientada a Objetos (POO)** en Dart.  
No es una app/CLI interactiva: es una colección de módulos con ejemplos ejecutables y un espacio para prácticas.

## Prerrequisito

- [Dart SDK](https://dart.dev/get-dart) instalado (>= 3.3.0).

Verifica la instalación:

```bash
dart --version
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
│   └── 21-extension-types-seguridad-tipos/
├── practicas/                # Retos por módulo (enunciado + solución de referencia)
│   ├── 01-clases-objetos/
│   │   ├── reto.md
│   │   └── solucion.dart
│   └── ... (misma convención para 02-21)
├── lib/                      # Código importable (soporte para tests de prácticas 06-21)
│   └── practicas/
├── test/                     # Tests automatizados (prácticas 06-21)
│   └── practicas/
├── analysis_options.yaml
├── pubspec.yaml
└── README.md
```

## Convención de nombres

- Directorios numerados con prefijo de dos dígitos + nombre en `kebab-case`: `NN-tema`.
- El mismo identificador se usa en `modules/` y en `practicas/` para vincular cada reto con su módulo.
- Módulo mínimo: `README.md` (explicación + diagrama ASCII/Mermaid) y `ejemplo.dart`.

## Cómo ejecutar un ejemplo

Desde la raíz del repositorio:

```bash
dart run modules/01-clases-objetos/ejemplo.dart
```

Cambia la ruta por el módulo que quieras explorar.

## Ruta de aprendizaje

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

## Prácticas

1. Lee el `README.md` del módulo correspondiente en `modules/`.
2. Abre el enunciado en `practicas/<NN-tema>/reto.md`.
3. Revisa/ejecuta la solución de referencia en `practicas/<NN-tema>/solucion.dart` (las prácticas 06-21 incluyen solución de referencia completa y verificable).
4. Ejecuta tu solución o la referencia:

```bash
dart run practicas/06-mixins-y-extensions/solucion.dart
```

## Verificación automática (prácticas 06-21)

```bash
dart pub get
dart analyze
dart test
```

- `lib/practicas/` contiene código importable usado por los tests.
- `test/practicas/` valida el comportamiento esperado de los retos 06-21.
- Los módulos/prácticas 01-05 se mantienen como base y no requieren cambios para esta verificación.
