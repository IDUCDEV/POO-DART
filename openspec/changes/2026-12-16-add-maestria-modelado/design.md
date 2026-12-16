# Design

## Context

Los módulos y proyectos contienen decenas de diagramas Mermaid, pero las specs `learning-modules`, `applied-projects` y `architecture-applied-projects` los exigen como material provisto. El `README.md` indica explícitamente "estudia los diagramas". Los cambios anteriores del tier de maestría ya entregan matriz, manifiesto de evidencia, informe de progreso, pistas y referencia aislada. Ver proposal.md para la motivación.

La restricción que moldea la solución es la misma que en el resto del repo: Mermaid debe seguir siendo texto versionable en Markdown y la verificación no puede añadir dependencias ni jobs de CI.

## Goals / Non-Goals

**Goals:**

- Pasar de consumir diagramas a producirlos a partir de requisitos.
- Dar criterios para elegir el tipo de diagrama en lugar de aplicar uno por costumbre.
- Hacer verificable la cadena requisito → elemento del modelo → símbolo del código → test.

**Non-Goals:**

- Validar UML en toda su extensión ni renderizar imágenes.
- Sustituir los diagramas existentes de módulos y proyectos.
- Modelar sistemas completos con múltiples servicios; cada ejercicio acota un dominio ya conocido.
- Añadir dependencias, cambiar el `pubspec.yaml` raíz ni ampliar el workflow de CI.

## Decisions

### 1. Mermaid en Markdown, sin conversión a imagen

`diagrama.md` guarda bloques Mermaid, igual que los `README.md` actuales. Se descartó PlantUML, Graphviz o exportación a PNG: exigirían tooling nuevo y romperían la decisión registrada en `2026-12-06-dart-poo-lab` de mantener diagramas versionables y legibles en texto plano.

### 2. Un ejercicio por tipo de diagrama

El catálogo cubre `classDiagram`, `sequenceDiagram`, `stateDiagram` y `flowchart`, inspirados respectivamente en los proyectos 01/09, 07/10, 06/10 y 10. Se descartó un único ejercicio gigante: no enseñaría a elegir y mezclaría criterios de corrección incompatibles.

### 3. `elementos.json` como fuente de verdad de la verificación

Cada ejercicio declara allí clases, relaciones, mensajes y estados esperados. El verificador comprueba su presencia en el texto Mermaid con búsquedas tolerantes y contrasta los identificadores de clase con los símbolos declarados en el API Dart de referencia. Se descartó un parser de Mermaid: añadiría una dependencia. Se descartó comparar con el modelo de referencia: convertiría la verificación en copia literal y delataría la solución.

### 4. Trazabilidad como tabla con identificadores

`trazabilidad.md` usa filas `Rnn → Enn → Snn → Tnn`: requisito, elemento del diagrama, símbolo del API y test. El verificador comprueba que no haya celdas vacías y que los identificadores existen en los manifiestos. Se descartó prosa libre: no se podría verificar sin juez semántico.

### 5. Coherencia arquitectónica con lista de flechas prohibidas

El manifiesto declara relaciones vetadas, como `Dominio --> Infraestructura`, replicando la regla del proyecto 10. El verificador las busca en el diagrama y falla si aparecen. Se descartó inferir la arquitectura del código: el propósito es comprobar que el modelo respeta la decisión ya documentada.

### 6. Pistas y referencia aisladas

Cada ejercicio tiene tres pistas de general a concreta y su modelo de referencia en `maestria/_referencia/modelado/`. El verificador no lee esa ruta y su salida nombra elementos ausentes sin revelar cómo dibujarlos. Se mantiene así el modelo ciego de los otros ejes.

### 7. Integración sin nuevas puertas automáticas

Los ejercicios se registran en `maestria/evidencia.json` y se documentan en `docs/MAESTRIA.md`; `maestria/progreso.dart` los ejecuta como otra evidencia. `dart analyze` y `dart test` siguen intactos. Se descartó añadir un job: no hay nada que instalar más allá del SDK presente.

## Risks / Trade-offs

- [El verificador puede aceptar un diagrama sintácticamente válido pero sin sentido] → La trazabilidad y el cotejo de símbolos reducen el riesgo; se acepta como límite de la verificación estructural.
- [Distintas sintaxis Mermaid válidas pueden no coincidir con los patrones] → La guía documenta la forma canónica y el verificador usa búsquedas tolerantes a espacios y alias.
- [Un cambio en el API de referencia puede invalidar el cotejo de símbolos] → Cada manifiesto fija el archivo Dart observado y `maestria/progreso.dart --validar` comprueba que la ruta existe antes de archivar cambios posteriores.
- [El estudiante puede copiar un diagrama existente] → Los enunciados introducen variantes de requisitos sobre dominios ya vistos y el modelo de referencia queda aislado; el riesgo residual se acepta igual que en los otros ejes.

## Migration Plan

No hay migración: los ejercicios son nuevos y los diagramas provistos no se editan. Para revertir, basta con eliminar `maestria/modelado/` y `maestria/_referencia/modelado/` y retirar sus entradas del manifiesto y de la documentación.

## Open Questions

Ninguna que cambie los artefactos o las tareas. Los dominios concretos de los cuatro ejercicios se eligen durante la implementación entre los ya presentes en los proyectos, con la restricción de que el API de referencia exponga los símbolos que el manifiesto declara.
