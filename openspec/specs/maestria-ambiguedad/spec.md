# maestria-ambiguedad Specification

## Purpose

Entrenar la toma de decisiones de diseño ante requisitos incompletos, obligando a formular preguntas y a justificar la solución antes de modificar un proyecto que ya tiene un contrato en verde.

## Requirements

### Requirement: Ejercicios anclados a proyectos existentes

El sistema SHALL publicar tres ejercicios de cambio de requisitos en `maestria/ambiguedad/`, vinculados respectivamente a los proyectos 01, 08 y 10, sobre moneda y redondeo, cobertura de tarifas y auditoría de aprobaciones.

#### Scenario: Ejercicios disponibles

- **WHEN** un estudiante explora `maestria/ambiguedad/`
- **THEN** encuentra tres subdirectorios numerados y en kebab-case, cada uno con el nombre del proyecto al que se ancla

#### Scenario: Anclaje documentado

- **WHEN** un estudiante abre el `contexto.md` de un ejercicio
- **THEN** encuentra la ruta del proyecto original y la API de referencia que debe permanecer compatible

### Requirement: Estructura mínima del ejercicio

Cada ejercicio SHALL incluir `contexto.md`, `change-request.md`, `preguntas.md`, `respuestas.md`, `pistas.md`, `decisiones.md`, `entrega.dart` y un verificador ejecutable con `dart run`.

#### Scenario: Archivos del ejercicio

- **WHEN** un estudiante abre un ejercicio de ambigüedad
- **THEN** encuentra los ocho archivos requeridos con nombres idénticos en los tres ejercicios

### Requirement: Requisito deliberadamente incompleto

Cada `change-request.md` SHALL describir el cambio deseado sin fijar al menos tres decisiones que sí están respondidas en `respuestas.md`, de modo que el estudiante tenga que decidir qué preguntar.

#### Scenario: Decisiones ausentes

- **WHEN** un estudiante lee un `change-request.md`
- **THEN** no encuentra las reglas de redondeo, conversión o conservación de datos que se revelan en `respuestas.md`

#### Scenario: Respuestas separadas

- **WHEN** un estudiante abre `contexto.md` o `change-request.md`
- **THEN** ninguno contiene el contenido de `respuestas.md`

### Requirement: Preguntas antes de programar

Cada `preguntas.md` SHALL permitir registrar al menos tres preguntas dirigidas a Producto, y el verificador SHALL rechazar la entrega cuando el archivo tenga menos de tres preguntas no vacías.

#### Scenario: Preguntas suficientes

- **WHEN** un estudiante escribe tres preguntas concretas y ejecuta el verificador
- **THEN** el verificador no reporta fallo por la sección de preguntas

#### Scenario: Preguntas ausentes

- **WHEN** un estudiante deja `preguntas.md` vacío o con menos de tres preguntas
- **THEN** el verificador falla e indica que faltan preguntas sin mostrar las respuestas

### Requirement: Respuestas cerradas y pistas escalonadas

Cada ejercicio SHALL mantener `respuestas.md` marcado como cerrado hasta que el estudiante haya escrito sus preguntas, y SHALL ofrecer hasta tres pistas en `pistas.md` de menor a mayor concreción sin incluir la implementación completa.

#### Scenario: Marcado de respuestas

- **WHEN** un estudiante abre `respuestas.md`
- **THEN** el archivo indica explícitamente que debe consultarse después de completar `preguntas.md`

#### Scenario: Pistas progresivas

- **WHEN** un estudiante consulta la segunda o tercera pista de un ejercicio
- **THEN** la pista aporta más información que la anterior y no contiene el código de la solución

#### Scenario: Verificación ciega

- **WHEN** un estudiante ejecuta el verificador con preguntas ausentes o entregas incompletas
- **THEN** la salida no revela el contenido de `respuestas.md` ni de las pistas posteriores

### Requirement: Decisión de arquitectura documentada

Cada `decisiones.md` SHALL contener al menos una decisión, la alternativa descartada y las consecuencias de la elección, en formato de ADR breve.

#### Scenario: ADR completo

- **WHEN** un estudiante documenta su decisión con los tres apartados requeridos
- **THEN** el verificador considera satisfecho el criterio de decisión

#### Scenario: ADR incompleto

- **WHEN** falta la alternativa descartada o las consecuencias
- **THEN** el verificador falla y nombra el apartado ausente sin proponer su contenido

### Requirement: Evolución sin romper el contrato previo

El verificador de cada ejercicio SHALL ejecutar la suite de aceptación del proyecto original y comprobar además el nuevo requisito sobre `entrega.dart`, concediendo éxito solo cuando ambas partes pasan.

#### Scenario: Contrato anterior preservado

- **WHEN** un estudiante implementa el cambio y ejecuta el verificador
- **THEN** la suite del proyecto original se ejecuta como proceso hijo y termina en verde antes de comprobar el cambio nuevo

#### Scenario: Regresión detectada

- **WHEN** el nuevo requisito rompe un comportamiento del proyecto original
- **THEN** el verificador falla identificando la regresión y termina con código de salida distinto de 0

#### Scenario: Cambio incompleto

- **WHEN** el contrato anterior pasa pero el nuevo requisito no
- **THEN** el verificador falla nombrando el criterio nuevo incumplido

### Requirement: Integración con la matriz de competencias

Cada ejercicio SHALL registrarse en `maestria/evidencia.json` como evidencia del nivel de decisión de la competencia vinculada y SHALL documentarse en `docs/MAESTRIA.md`.

#### Scenario: Evidencia registrada

- **WHEN** un estudiante consulta su progreso tras resolver un ejercicio
- **THEN** el nivel de decisión de la competencia vinculada aparece como alcanzado

#### Scenario: Ejercicio documentado

- **WHEN** un estudiante abre `docs/MAESTRIA.md`
- **THEN** encuentra los comandos para ejecutar los verificadores de los tres ejercicios

### Requirement: Compatibilidad y sin dependencias nuevas

El cambio SHALL dejar intactos los proyectos 01-10, sus APIs y tests, los módulos, las prácticas, `lib/`, `test/`, `pubspec.yaml` y la suite base, usando solo la SDK de Dart y, como máximo, `package:test` ya declarado.

#### Scenario: Proyectos originales intactos

- **WHEN** se revisan los archivos bajo `proyectos/` y `test/proyectos/` tras el cambio
- **THEN** ninguno aparece modificado o eliminado

#### Scenario: Suite base en verde

- **WHEN** se ejecutan `dart analyze` y `dart test` en la raíz
- **THEN** el análisis no reporta issues y los tests existentes siguen pasando sin modificaciones
