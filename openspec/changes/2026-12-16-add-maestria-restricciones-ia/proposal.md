# Proposal

## Why

La IA ya produce código Dart plausible en segundos, pero no sabe qué invariantes debe respetar un dominio salvo que se las digamos. El repositorio tiene verificadores y fitness tests que juzgan el resultado; falta entrenar la habilidad previa de convertir una intención de diseño en restricciones que el generador no pueda ignorar y el revisor pueda ejecutar.

## What Changes

- Crear `maestria/ia/` con plantillas de contrato de generación que declaren intención, invariantes, límites de dependencia y criterios de aceptación, inspiradas en los módulos 14, 22, 23 y 24 y en el fitness test del proyecto 10.
- Publicar katas donde el estudiante recibe un `generado.dart` con un defecto sutil y debe escribir `contrato.md` y `revision.md` para detectarlo, sin entregar un parche: se invierte la dirección del eje de detección.
- Añadir fitness tests ejecutables con `dart run` para reglas como "el dominio no importa `dart:io` o `dart:convert`", "sin `DateTime.now()` en el dominio", "switch exhaustivo sobre tipos sellados" y "value object con constructor privado".
- Incluir un checklist de decisión para justificar cuándo **no** aplicar un patrón y qué consecuencia tendría la elección, en formato breve y verificable por estructura.
- Añadir tres pistas escalonadas por kata, una implementación de referencia aislada en `maestria/_referencia/ia/` y un verificador ciego que jamás muestra la solución.
- Registrar las katas en `maestria/evidencia.json` y `maestria/COMPETENCIAS.md` y documentar el flujo en `docs/MAESTRIA.md`.
- Mantener intactos módulos, prácticas, proyectos, `lib/`, `test/`, el `pubspec.yaml` raíz y la suite base.

## Capabilities

### New Capabilities

- `maestria-restricciones-ia`: define la práctica de convertir decisiones de POO en contratos ejecutables que acoten la generación de código y guíen su revisión crítica.

### Modified Capabilities

- Ninguna. Los cambios `maestria-competencias`, `maestria-deteccion`, `maestria-ambiguedad` y `maestria-flutter` mantienen sus requisitos: este cambio solo añade una capacidad nueva dentro del mismo tier.

## Impact

- Directorios nuevos: `maestria/ia/` con `contratos/`, `katas/`, `fitness/`, `pistas/` y `maestria/_referencia/ia/`.
- Archivos existentes del tier de maestría que se amplían: `maestria/evidencia.json`, `maestria/COMPETENCIAS.md` y `docs/MAESTRIA.md`.
- Sin dependencias nuevas: contratos, katas, fitness tests y verificadores usan solo la SDK de Dart y, como máximo, `package:test` ya declarado.
- Sin cambios en `dart analyze`, `dart test` ni en el workflow de CI; los verificadores se ejecutan de forma manual o desde `maestria/progreso.dart`.
