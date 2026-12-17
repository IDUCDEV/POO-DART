# maestria-restricciones-ia Specification

## Purpose

Entrenar la formulación de restricciones ejecutables que acoten la generación de código por IA y permitan revisar críticamente el resultado sin revelar la solución esperada.

## Requirements

### Requirement: Plantillas de contrato de generación

El sistema SHALL publicar en `maestria/ia/contratos/` plantillas que declaren intención, invariantes, límites de dependencia y criterios de aceptación para pedir código a un generador.

#### Scenario: Plantilla disponible

- **WHEN** un estudiante abre `maestria/ia/contratos/`
- **THEN** encuentra plantillas con los cuatro apartados requeridos y un ejemplo completado

#### Scenario: Apartados diferenciados

- **WHEN** un estudiante compara dos plantillas del catálogo
- **THEN** puede distinguir la intención del sistema de los criterios que la verifican

### Requirement: Katas de código generado

El sistema SHALL publicar katas en `maestria/ia/katas/` con un `generado.dart` que contiene un defecto sutil, junto con `contrato.md` y `revision.md` editables, sin incluir un parche del código generado.

#### Scenario: Archivos de la kata

- **WHEN** un estudiante abre una kata de restricciones
- **THEN** encuentra los tres archivos requeridos y ningún parche editable del código generado

#### Scenario: Defecto observable

- **WHEN** un estudiante ejecuta `generado.dart` con `dart run`
- **THEN** el programa compila y muestra un resultado incorrecto atribuible al defecto de la kata

### Requirement: Detección mediante contrato

Cada kata SHALL exigir que el estudiante escriba el contrato que habría impedido el defecto y una revisión que lo identifique, en lugar de corregir `generado.dart`.

#### Scenario: Entrega sin parche

- **WHEN** un estudiante entrega la kata
- **THEN** `generado.dart` permanece sin cambios y la entrega consiste en `contrato.md` y `revision.md`

#### Scenario: Contrato ausente

- **WHEN** un estudiante entrega solo la revisión sin contrato
- **THEN** el verificador falla e indica que falta el contrato sin mostrar el esperado

### Requirement: Fitness tests ejecutables

El sistema SHALL ofrecer fitness tests ejecutables con `dart run` para comprobar que el dominio no importa `dart:io` ni `dart:convert`, que no usa `DateTime.now()`, que los tipos sellados se manejan con decisión exhaustiva y que los value objects tienen constructor privado.

#### Scenario: Dependencia prohibida

- **WHEN** se ejecuta el fitness test sobre código de dominio que importa `dart:io`
- **THEN** la comprobación falla y nombra la regla de dependencias incumplida

#### Scenario: Dominio aislado

- **WHEN** se ejecuta el fitness test sobre código de dominio que cumple las cuatro reglas
- **THEN** todas las comprobaciones terminan con éxito

### Requirement: Verificación ciega del contrato

El verificador de cada kata SHALL comprobar que el contrato declarado cubre el defecto y que la revisión identifica el criterio correspondiente, termina con código 0 solo cuando ambas partes son correctas y nunca muestra la solución.

#### Scenario: Contrato suficiente

- **WHEN** un estudiante declara las invariantes y el criterio que detectan el defecto
- **THEN** el verificador imprime un mensaje de éxito y termina con código de salida 0

#### Scenario: Criterio incorrecto

- **WHEN** la revisión nombra un criterio que no corresponde al defecto
- **THEN** el verificador falla sin revelar cuál sería el criterio correcto

#### Scenario: Salida sin solución

- **WHEN** un estudiante ejecuta el verificador con una entrega incompleta
- **THEN** la salida no contiene fragmentos de la solución ni rutas hacia `maestria/_referencia/ia/`

### Requirement: Checklist de decisión

El sistema SHALL incluir un checklist que exija decisión, alternativa descartada, consecuencia y una explicación de cuándo no aplicar el patrón, verificable por la presencia de esos apartados.

#### Scenario: Checklist completo

- **WHEN** un estudiante completa los cuatro apartados del checklist
- **THEN** el verificador considera satisfecho el criterio de decisión

#### Scenario: Checklist incompleto

- **WHEN** falta la alternativa descartada o el cuándo no aplicar
- **THEN** el verificador falla y nombra el apartado ausente sin proponer su contenido

### Requirement: Pistas escalonadas y referencia aislada

Cada kata SHALL ofrecer tres pistas de menor a mayor concreción y SHALL ubicar la implementación de referencia en `maestria/_referencia/ia/` sin que ninguna kata, verificación ni informe la importe.

#### Scenario: Pistas progresivas

- **WHEN** un estudiante consulta la segunda pista después de la primera
- **THEN** la segunda aporta más información y ninguna contiene el contrato completo

#### Scenario: Referencia separada

- **WHEN** se inspeccionan los archivos de una kata y de su verificador
- **THEN** ninguno apunta a `maestria/_referencia/ia/`

### Requirement: Integración con la matriz de competencias

Cada kata SHALL registrarse en `maestria/evidencia.json` como evidencia de los niveles de detección y decisión de la competencia vinculada, y SHALL documentarse en `docs/MAESTRIA.md`.

#### Scenario: Evidencia registrada

- **WHEN** un estudiante consulta su progreso tras resolver una kata
- **THEN** los niveles vinculados aparecen como alcanzados

#### Scenario: Flujo documentado

- **WHEN** un estudiante abre `docs/MAESTRIA.md`
- **THEN** encuentra los comandos para ejecutar los fitness tests y los verificadores de las katas

### Requirement: Compatibilidad y sin dependencias nuevas

El cambio SHALL dejar intactos módulos, prácticas, proyectos, `lib/`, `test/`, el `pubspec.yaml` raíz y la suite base, usando solo la SDK de Dart y, como máximo, `package:test` ya declarado.

#### Scenario: Suite base en verde

- **WHEN** se ejecutan `dart analyze` y `dart test` en la raíz
- **THEN** el análisis no reporta issues y los tests existentes siguen pasando sin modificaciones

#### Scenario: Dependencias sin cambios

- **WHEN** se inspecciona `pubspec.yaml`
- **THEN** no aparecen dependencias de runtime nuevas
