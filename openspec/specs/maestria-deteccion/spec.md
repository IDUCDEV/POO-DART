# maestria-deteccion Specification

## Purpose

Entrenar la lectura crítica de código en Dart mediante casos con defectos deliberados que el estudiante debe identificar, explicar y corregir sin que la solución quede a la vista.

## Requirements

### Requirement: Catálogo inicial de casos de detección

El sistema SHALL publicar entre 6 y 8 casos en `maestria/deteccion/casos/` que cubran igualdad sin `hashCode`, sustitución que rompe LSP, fecha obtenida con `DateTime.now()` dentro del dominio, suscripción de stream sin cancelar, copia superficial de un objeto mutable, constructor que evita la validación, dependencia de infraestructura desde el dominio y uso inseguro de valores anulables.

#### Scenario: Catálogo disponible

- **WHEN** un estudiante explora `maestria/deteccion/casos/`
- **THEN** encuentra entre 6 y 8 subdirectorios numerados y en kebab-case, cada uno con al menos uno de los defectos listados

#### Scenario: Origen de los defectos

- **WHEN** un estudiante lee la descripción de un caso
- **THEN** puede vincular el defecto con un tema de los módulos 14, 16, 17, 24, 09 o 10

### Requirement: Estructura mínima de un caso

Cada caso SHALL incluir `caso.dart` con el código a analizar, `respuesta.md` editable, `parche.dart` editable y un verificador ejecutable con `dart run`.

#### Scenario: Archivos del caso

- **WHEN** un estudiante abre un caso de detección
- **THEN** encuentra los cuatro archivos requeridos con nombres idénticos en todos los casos

#### Scenario: Código analizable

- **WHEN** un estudiante ejecuta `caso.dart` con `dart run`
- **THEN** el programa compila y muestra una situación donde el defecto produce un resultado observablemente incorrecto

### Requirement: Formato de respuesta estructurada

Cada `respuesta.md` SHALL permitir declarar una lista de defectos con identificador, número de línea, principio violado, consecuencia y cambio corrector, además del número de pistas consultadas.

#### Scenario: Declaración de defectos

- **WHEN** un estudiante termina el análisis de un caso
- **THEN** su respuesta contiene una entrada por defecto con los cinco campos requeridos y el conteo de pistas usadas

#### Scenario: Respuesta incompleta

- **WHEN** un estudiante deja algún campo sin completar
- **THEN** el verificador indica qué campo falta sin revelar el valor esperado

### Requirement: Pistas escalonadas

Cada caso SHALL ofrecer hasta tres pistas en `maestria/deteccion/pistas/`, de menor a mayor concreción, de modo que cada pista pueda consultarse sin consultar las siguientes.

#### Scenario: Consulta de una pista

- **WHEN** un estudiante abre la primera pista de un caso
- **THEN** obtiene una orientación general sobre el tipo de defecto sin la línea exacta ni el código corregido

#### Scenario: Pistas posteriores

- **WHEN** un estudiante consulta una pista segunda o tercera
- **THEN** la pista es más concreta que la anterior y sigue sin contener el parche completo

#### Scenario: Registro de uso

- **WHEN** un estudiante consulta una pista
- **THEN** puede incrementar el contador de pistas usadas en su respuesta antes de verificar

### Requirement: Verificación ciega por caso

El verificador de cada caso SHALL comprobar el comportamiento de `parche.dart` con pruebas no visibles en el enunciado y validar que los identificadores declarados en la respuesta corresponden a los defectos del caso, terminando con código 0 solo cuando ambas partes son correctas.

#### Scenario: Caso resuelto

- **WHEN** un estudiante corrige todos los defectos y declara sus identificadores correctamente
- **THEN** el verificador imprime un mensaje de éxito y termina con código de salida 0

#### Scenario: Defecto no corregido

- **WHEN** el parche mantiene uno de los defectos del caso
- **THEN** el verificador falla, nombra el criterio incumplido y termina con código de salida distinto de 0

#### Scenario: Identificador incorrecto

- **WHEN** la respuesta declara un identificador que no pertenece al caso
- **THEN** el verificador falla sin mostrar cuál es el identificador correcto

### Requirement: Salida sin soluciones

La salida del verificador SHALL limitarse a criterios cumplidos, criterios incumplidos y el conteo de pistas usadas, sin incluir código de referencia ni rutas de `maestria/_referencia/`.

#### Scenario: Salida ciega

- **WHEN** un estudiante ejecuta el verificador de un caso sin resolver
- **THEN** la salida no contiene fragmentos de la solución ni rutas hacia ella

### Requirement: Soluciones de referencia aisladas

Las soluciones de referencia SHALL ubicarse en `maestria/_referencia/` y SHALL NO ser importadas por `caso.dart`, `parche.dart`, `respuesta.md` ni por los verificadores.

#### Scenario: Referencia separada

- **WHEN** se inspeccionan los imports de un caso y de su verificador
- **THEN** ninguno apunta a `maestria/_referencia/`

#### Scenario: Informe de progreso ciego

- **WHEN** `maestria/progreso.dart` reporta el nivel de un caso de detección
- **THEN** el informe no revela la ruta ni el contenido de la solución de referencia

### Requirement: Integración con la matriz de competencias

Cada caso SHALL registrarse en `maestria/evidencia.json` como evidencia del nivel de detección de la competencia correspondiente y SHALL documentarse en `docs/MAESTRIA.md`.

#### Scenario: Evidencia registrada

- **WHEN** un estudiante consulta su progreso tras resolver un caso
- **THEN** el nivel de detección de la competencia vinculada aparece como alcanzado

#### Scenario: Caso documentado

- **WHEN** un estudiante abre `docs/MAESTRIA.md`
- **THEN** encuentra los comandos para ejecutar los casos y sus verificadores

### Requirement: Compatibilidad y sin dependencias nuevas

El cambio SHALL dejar intactos módulos, prácticas, proyectos, `lib/`, `test/`, `pubspec.yaml` y la suite base, usando solo la SDK de Dart y, como máximo, `package:test` ya declarado.

#### Scenario: Suite base en verde

- **WHEN** se ejecutan `dart analyze` y `dart test` en la raíz
- **THEN** el análisis no reporta issues y los tests existentes siguen pasando sin modificaciones

#### Scenario: Dependencias sin cambios

- **WHEN** se inspecciona `pubspec.yaml`
- **THEN** no aparecen dependencias de runtime nuevas
