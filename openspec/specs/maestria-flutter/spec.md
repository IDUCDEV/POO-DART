# maestria-flutter Specification

## Purpose

Transferir las decisiones de diseño aprendidas en la ruta Dart a una interfaz Flutter observable, comprobando que los estados, los errores y las dependencias se comportan igual cuando el consumidor es un widget.

## Requirements

### Requirement: Paquete Flutter aislado

El sistema SHALL ubicar el tier de Flutter en `maestria/flutter/` con un `pubspec.yaml` propio que declare el SDK de Flutter, sin añadir paquetes de terceros ni modificar el `pubspec.yaml` raíz.

#### Scenario: Paquete independiente

- **WHEN** un estudiante ejecuta `flutter pub get` dentro de `maestria/flutter/`
- **THEN** la resolución termina sin modificar `pubspec.yaml` ni `pubspec.lock` de la raíz

#### Scenario: Sin dependencias externas

- **WHEN** se inspecciona el `pubspec.yaml` anidado
- **THEN** la única dependencia declarada es el SDK de Flutter y no aparecen paquetes de terceros

### Requirement: Aislamiento de la verificación raíz

El sistema SHALL excluir `maestria/flutter/**` del análisis del paquete raíz y SHALL mantener `dart test` en la raíz sin descubrir los tests del paquete anidado.

#### Scenario: Análisis raíz limpio

- **WHEN** se ejecuta `dart analyze` desde la raíz con Dart SDK y sin Flutter en `PATH`
- **THEN** el análisis termina sin errores y no intenta resolver imports de Flutter

#### Scenario: Suite raíz intacta

- **WHEN** se ejecuta `dart test` desde la raíz
- **THEN** solo se ejecutan los tests existentes bajo `test/` y no los de `maestria/flutter/test/`

### Requirement: Estados de pantalla exhaustivos

La pantalla del ejercicio SHALL representar cargando, datos y error con un tipo sellado, y SHALL construir un único resultado visual por estado mediante una decisión exhaustiva.

#### Scenario: Estado cargando

- **WHEN** el repositorio aún no responde y se construye la pantalla
- **THEN** se muestra un indicador de carga y no se muestran datos ni el error

#### Scenario: Estado con datos

- **WHEN** el repositorio responde con datos válidos
- **THEN** se muestran los datos y no aparece el indicador de carga ni el mensaje de error

#### Scenario: Estado de error

- **WHEN** el repositorio responde con un fallo
- **THEN** se muestra el mensaje del fallo y no se muestran datos parciales

### Requirement: Errores de dominio convertidos en estado

La pantalla SHALL obtener el estado de error a partir de un resultado de dominio, sin lanzar excepciones hacia el árbol de widgets ni mostrar un mensaje genérico que oculte el fallo original.

#### Scenario: Mensaje del fallo

- **WHEN** el dominio devuelve un fallo con un mensaje concreto
- **THEN** el estado de error conserva ese mensaje y la pantalla lo muestra

#### Scenario: Sin excepción en la UI

- **WHEN** el repositorio produce un fallo esperado durante la carga
- **THEN** la construcción del widget termina normalmente y el error se representa como estado

### Requirement: Repositorio inyectado en la pantalla

La pantalla SHALL recibir su repositorio desde el exterior y SHALL NO importar `dart:io`, `dart:convert` ni implementaciones de persistencia en el código de la interfaz.

#### Scenario: Sustitución del repositorio

- **WHEN** un test construye la pantalla con un repositorio de prueba que devuelve datos fijos
- **THEN** la pantalla muestra esos datos sin cambiar su código

#### Scenario: Frontera de la interfaz

- **WHEN** se inspeccionan los imports del código de la pantalla
- **THEN** no aparecen `dart:io`, `dart:convert` ni adaptadores de persistencia

### Requirement: Tests de widget de los tres estados

El paquete anidado SHALL incluir tests de widget que construyan la pantalla, avancen el tiempo de prueba y comprueben los tres estados con localizadores de texto y matcher de presencia.

#### Scenario: Prueba de carga

- **WHEN** se ejecuta `flutter test` en el paquete anidado con un repositorio que nunca responde
- **THEN** el test encuentra exactamente un indicador de carga y no encuentra datos

#### Scenario: Prueba de datos y error

- **WHEN** se ejecuta `flutter test` con repositorios que devuelven datos y fallos respectivamente
- **THEN** los tests encuentran el contenido esperado en cada caso y no encuentran el contenido del otro estado

### Requirement: Verificación ciega con pistas

El ejercicio SHALL ofrecer tres pistas escalonadas, mantener la implementación de referencia en `maestria/_referencia/flutter/` y proveer un verificador que ejecute comprobaciones de widget no incluidas en el enunciado sin revelar la solución en su salida.

#### Scenario: Pistas progresivas

- **WHEN** un estudiante consulta la primera pista y después la segunda
- **THEN** la segunda aporta más información que la primera y ninguna contiene el código completo

#### Scenario: Verificación sin spoilers

- **WHEN** un estudiante ejecuta el verificador con una entrega incompleta
- **THEN** la salida nombra el estado o la dependencia incumplida sin mostrar la implementación de referencia ni su ruta

#### Scenario: Entrega resuelta

- **WHEN** la entrega muestra los tres estados y usa el repositorio inyectado
- **THEN** el verificador termina con código de salida 0

### Requirement: Integración en CI

El workflow de CI SHALL conservar el job Dart existente y SHALL añadir un job independiente que instale el SDK de Flutter, ejecute `flutter pub get`, `flutter analyze` y `flutter test` dentro de `maestria/flutter/`.

#### Scenario: CI Dart intacto

- **WHEN** se ejecuta el job Dart del workflow
- **THEN** realiza las mismas etapas de formato, análisis y tests que antes del cambio

#### Scenario: CI Flutter

- **WHEN** se ejecuta el job Flutter del workflow
- **THEN** instala el SDK, resuelve dependencias y ejecuta análisis y tests del paquete anidado

### Requirement: Integración con la matriz de competencias

El ejercicio SHALL registrarse en `maestria/evidencia.json` como evidencia del nivel de transferencia de las competencias vinculadas y SHALL documentarse en `docs/MAESTRIA.md` con sus comandos y prerrequisitos.

#### Scenario: Evidencia registrada

- **WHEN** un estudiante consulta su progreso tras resolver el ejercicio de Flutter
- **THEN** el nivel de transferencia de las competencias vinculadas aparece como alcanzado

#### Scenario: Guía documentada

- **WHEN** un estudiante abre `docs/MAESTRIA.md`
- **THEN** encuentra los comandos para analizar y probar el paquete anidado y el requisito de tener Flutter SDK

### Requirement: Compatibilidad de la ruta principal

El cambio SHALL dejar intactos módulos, prácticas, proyectos, `lib/`, `test/`, el `pubspec.yaml` raíz y la suite base, usando solo el SDK de Flutter en el paquete anidado.

#### Scenario: Contenido previo sin cambios

- **WHEN** se revisan los directorios de la ruta 01-25 y los proyectos 01-10
- **THEN** ninguno aparece modificado o eliminado por este cambio

#### Scenario: Suite base en verde

- **WHEN** se ejecutan `dart analyze` y `dart test` en la raíz
- **THEN** el análisis no reporta issues y los tests existentes siguen pasando sin modificaciones
