# maestria-competencias Specification

## Purpose

Define una forma observable de medir el dominio de POO y Dart dentro del repositorio de estudio, para que el estudiante pueda decidir qué le falta practicar en lugar de solo qué contenidos ha recorrido.

## Requirements

### Requirement: Matriz de competencias publicada

El sistema SHALL publicar en `maestria/COMPETENCIAS.md` una matriz con una fila por competencia de POO y Dart, derivada de los temas de los módulos 01-25 y proyectos 01-10, con columnas para los niveles N1 a N5.

#### Scenario: Matriz disponible

- **WHEN** un estudiante abre `maestria/COMPETENCIAS.md`
- **THEN** encuentra una fila por competencia y las columnas N1, N2, N3, N4 y N5 con contenidos distintos en cada celda

### Requirement: Niveles definidos por comportamientos observables

Cada celda de la matriz SHALL describir un comportamiento que pueda comprobarse con un artefacto o un comando, y SHALL evitar referencias a tiempo dedicado, a haber leído un tema o a haber visto una solución.

#### Scenario: Nivel verificable

- **WHEN** un estudiante lee la descripción de un nivel de una competencia
- **THEN** puede identificar la acción concreta que debe realizarse para demostrarlo y el artefacto que la evidencia

#### Scenario: Sin niveles por exposición

- **WHEN** se revisan las celdas de la matriz
- **THEN** ninguna usa "leyó", "vio" o "pasó tiempo" como criterio de nivel

### Requirement: Progresión de niveles consistente

La matriz SHALL ordenar los niveles de N1 a N5 de menor a mayor autonomía, de modo que reconozco, reproduzco, detecto, decido y transfiero aparezcan en ese orden para cada competencia.

#### Scenario: Orden de autonomía

- **WHEN** un estudiante recorre una fila de la matriz de izquierda a derecha
- **THEN** los niveles pasan de reconocer un concepto a transferirlo a otro contexto sin que el orden se invierta en ninguna fila

### Requirement: Evidencia asociada a cada nivel

Cada nivel de cada competencia SHALL asociarse al menos a un tipo de evidencia verificable: test existente, verificador de entrega, kata de detección, decisión de arquitectura documentada o demostración ejecutable.

#### Scenario: Evidencia identificada

- **WHEN** un estudiante selecciona un nivel de una competencia
- **THEN** la matriz indica qué tipo de artefacto demuestra ese nivel y dónde se encuentra o se creará

### Requirement: Cobertura de la ruta existente

La matriz SHALL cubrir competencias de los módulos 01-25 y de los proyectos 01-10 sin modificar esos directorios, sus APIs ni sus tests.

#### Scenario: Competencias de la base

- **WHEN** se comparan las filas de la matriz con los temas de `modules/` y `proyectos/`
- **THEN** cada tema de la ruta 01-25 y cada proyecto 01-10 aparece representado por al menos una competencia

#### Scenario: Contenido previo intacto

- **WHEN** se ejecutan `dart analyze` y `dart test` tras publicar la matriz
- **THEN** el análisis no reporta issues y la suite existente sigue pasando sin cambios

### Requirement: Manifiesto de evidencia ejecutable

El sistema SHALL incluir `maestria/evidencia.json` con una entrada por nivel que nombre el verificador a ejecutar y el criterio observable que ese verificador comprueba.

#### Scenario: Manifiesto consultable

- **WHEN** un estudiante abre `maestria/evidencia.json`
- **THEN** cada entrada contiene la competencia, el nivel, la ruta del verificador y el criterio comprobado

#### Scenario: Verificador ausente

- **WHEN** una entrada del manifiesto apunta a un verificador que aún no existe porque pertenece a un cambio posterior
- **THEN** el informe marca esa evidencia como pendiente sin tratarla como fallo del estudiante

### Requirement: Informe de progreso por competencia

El comando `dart run maestria/progreso.dart` SHALL leer el manifiesto, ejecutar los verificadores disponibles y mostrar una tabla en español con la competencia, el nivel más alto alcanzado y la siguiente evidencia pendiente.

#### Scenario: Informe generado

- **WHEN** un estudiante ejecuta `dart run maestria/progreso.dart` desde la raíz del repositorio
- **THEN** el comando termina con código de salida 0 y muestra una fila por competencia con su nivel alcanzado y su siguiente paso

#### Scenario: Nivel parcial

- **WHEN** un estudiante cumple los niveles N1 y N2 de una competencia pero no el N3
- **THEN** el informe muestra N2 como nivel alcanzado y N3 como siguiente evidencia pendiente

### Requirement: Informe ciego

El informe de progreso SHALL comunicar solo el nivel alcanzado, la evidencia pendiente y el criterio que falló, sin mostrar código de soluciones de referencia ni la ruta de archivos de `_referencia/`.

#### Scenario: Sin soluciones filtradas

- **WHEN** un verificador falla y el estudiante consulta el informe de progreso
- **THEN** el informe indica el criterio incumplido sin revelar la implementación de referencia

### Requirement: Acceso documentado

El sistema SHALL publicar `docs/MAESTRIA.md` con el propósito del tier, el comando de progreso y la relación entre la matriz y la ruta 01-25 y los proyectos 01-10, sin editar el `README.md` existente.

#### Scenario: Guía de acceso

- **WHEN** un estudiante abre `docs/MAESTRIA.md`
- **THEN** encuentra el comando para ver su progreso y una explicación de cómo la matriz se apoya en los módulos y proyectos existentes

#### Scenario: Comandos válidos

- **WHEN** un estudiante copia y ejecuta los comandos documentados en `docs/MAESTRIA.md`
- **THEN** los comandos funcionan desde la raíz del repositorio

### Requirement: Sin dependencias de runtime

El cambio SHALL implementarse solo con la SDK de Dart, sin añadir dependencias de runtime ni modificar `pubspec.yaml`.

#### Scenario: Dependencias sin cambios

- **WHEN** se inspecciona `pubspec.yaml` tras el cambio
- **THEN** no hay dependencias de runtime nuevas y las dependencias de desarrollo siguen siendo solo `lints` y `test`
