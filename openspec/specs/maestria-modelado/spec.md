# maestria-modelado Specification

## Purpose

Entrenar la elección y producción de diagramas que traducen requisitos en modelos verificables y coherentes con el código y con la arquitectura declarada.

## Requirements

### Requirement: Guía de tipos de diagrama

El sistema SHALL publicar en `maestria/modelado/guia/` una guía breve que indique cuándo conviene `classDiagram`, `sequenceDiagram`, `stateDiagram` y `flowchart`, usando como ejemplos los diagramas ya presentes en módulos y proyectos.

#### Scenario: Criterios de elección

- **WHEN** un estudiante abre la guía de modelado
- **THEN** encuentra para cada tipo una situación en la que conviene y otra en la que no

#### Scenario: Ejemplos vinculados

- **WHEN** un estudiante sigue un ejemplo de la guía
- **THEN** el ejemplo apunta a un diagrama real de `modules/` o `proyectos/`

### Requirement: Ejercicios de modelado desde requisitos

El sistema SHALL publicar ejercicios en `maestria/modelado/ejercicios/` con `requisitos.md` y un `diagrama.md` editable que el estudiante debe completar en Mermaid, sin recibir el diagrama resuelto.

#### Scenario: Archivos del ejercicio

- **WHEN** un estudiante abre un ejercicio de modelado
- **THEN** encuentra `requisitos.md`, `diagrama.md` sin resolver y un verificador ejecutable

#### Scenario: Producción del diagrama

- **WHEN** un estudiante abre `diagrama.md` antes de resolverlo
- **THEN** no encuentra el modelo completo, solo la estructura inicial donde debe dibujarlo

### Requirement: Cobertura de los cuatro tipos de diagrama

El catálogo SHALL incluir al menos un ejercicio para cada uno de los cuatro tipos descritos en la guía.

#### Scenario: Catálogo variado

- **WHEN** un estudiante revisa los ejercicios disponibles
- **THEN** encuentra al menos cuatro ejercicios que cubren clases, secuencia, estados y flujo

### Requirement: Trazabilidad requisito, modelo y código

Cada ejercicio SHALL incluir `trazabilidad.md` que enlace cada requisito con al menos un elemento del diagrama, un símbolo del API Dart y un test existente.

#### Scenario: Trazabilidad completa

- **WHEN** un estudiante completa la tabla de trazabilidad
- **THEN** cada requisito aparece vinculado a un elemento del modelo, un símbolo del API y un test

#### Scenario: Requisito sin enlace

- **WHEN** un requisito no está vinculado a un elemento del modelo
- **THEN** el verificador falla y nombra el identificador del requisito sin dar la solución

### Requirement: Verificación por manifiesto de elementos

Cada ejercicio SHALL declarar en `elementos.json` las clases, relaciones, mensajes y estados esperados, y el verificador SHALL comprobar esos elementos en el texto Mermaid y contrastar los símbolos con el API Dart sin añadir dependencias.

#### Scenario: Diagrama completo

- **WHEN** el diagrama contiene todos los elementos declarados y los símbolos existen en el API
- **THEN** el verificador imprime un mensaje de éxito y termina con código de salida 0

#### Scenario: Elemento ausente

- **WHEN** falta una relación o un mensaje declarado en el manifiesto
- **THEN** el verificador falla y nombra el tipo de elemento ausente sin mostrar el modelo completo

#### Scenario: Símbolo inexistente

- **WHEN** el diagrama nombra una clase que no existe en el API de referencia
- **THEN** el verificador falla e identifica el símbolo no encontrado

### Requirement: Coherencia con la arquitectura declarada

El verificador SHALL rechazar diagramas que contradigan la regla de dependencias del proyecto de referencia, incluida la prohibición de que el dominio dependa de infraestructura.

#### Scenario: Flecha prohibida

- **WHEN** el diagrama muestra una dependencia del dominio hacia infraestructura
- **THEN** el verificador falla y nombra la regla de dependencias incumplida

#### Scenario: Dependencias correctas

- **WHEN** el diagrama respeta la dirección de dependencias declarada
- **THEN** el verificador no reporta fallo por coherencia arquitectónica

### Requirement: Pistas escalonadas y referencia aislada

Cada ejercicio SHALL ofrecer tres pistas de menor a mayor concreción y SHALL guardar el modelo de referencia en `maestria/_referencia/modelado/` sin que el verificador lo importe.

#### Scenario: Pistas progresivas

- **WHEN** un estudiante consulta la tercera pista después de la segunda
- **THEN** la tercera es más concreta y ninguna incluye el diagrama completo

#### Scenario: Referencia separada

- **WHEN** se inspeccionan los imports del verificador de un ejercicio
- **THEN** ninguno apunta a `maestria/_referencia/modelado/`

### Requirement: Verificación ciega

La salida del verificador SHALL limitarse a elementos presentes, elementos ausentes y fallos de trazabilidad, sin incluir el modelo de referencia ni su ruta.

#### Scenario: Entrega incompleta

- **WHEN** un estudiante ejecuta el verificador con un diagrama sin resolver
- **THEN** la salida nombra los elementos pendientes sin revelar cómo dibujarlos

### Requirement: Integración con la matriz de competencias

Cada ejercicio SHALL registrarse en `maestria/evidencia.json` como evidencia de modelado y decisión, y SHALL documentarse en `docs/MAESTRIA.md` con sus comandos.

#### Scenario: Evidencia registrada

- **WHEN** un estudiante consulta su progreso tras resolver un ejercicio
- **THEN** los niveles de modelado y decisión vinculados aparecen como alcanzados

#### Scenario: Ejercicio documentado

- **WHEN** un estudiante abre `docs/MAESTRIA.md`
- **THEN** encuentra los comandos de los verificadores de modelado y el requisito de escribir Mermaid

### Requirement: Compatibilidad y sin dependencias nuevas

El cambio SHALL dejar intactos los diagramas provistos en módulos y proyectos, sus APIs, tests, `lib/`, `test/`, el `pubspec.yaml` raíz y la suite base, usando solo la SDK de Dart y, como máximo, `package:test` ya declarado.

#### Scenario: Contenido previo sin cambios

- **WHEN** se revisan `modules/` y `proyectos/` tras el cambio
- **THEN** ninguno de sus diagramas, APIs ni tests aparece modificado o eliminado

#### Scenario: Suite base en verde

- **WHEN** se ejecutan `dart analyze` y `dart test` en la raíz
- **THEN** el análisis no reporta issues y los tests existentes siguen pasando sin modificaciones
