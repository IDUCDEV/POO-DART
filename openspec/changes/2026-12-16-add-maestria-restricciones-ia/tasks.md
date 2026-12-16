# Tasks

## 1. Contratos y convención

- [ ] 1.1 Crear `maestria/ia/contratos/` con una plantilla por tipo de restricción y un ejemplo completado; verificar que cada plantilla contiene los apartados INTENCION, INVARIANTES, LIMITES y CRITERIOS y que el ejemplo los desarrolla todos.
- [ ] 1.2 Definir los identificadores estables de invariante (`INV-01` en adelante) y el formato de `revision.md`; verificar que la plantilla aparece en `docs/MAESTRIA.md` y que ningún enunciado de kata revela qué identificador está involucrado.

## 2. Fitness tests ejecutables

- [ ] 2.1 Crear `maestria/ia/fitness/imports_prohibidos.dart` que lea como texto la ruta de dominio declarada y detecte `dart:io` y `dart:convert`; verificar que falla con una muestra que importa `dart:io` y termina con código 0 con una muestra limpia.
- [ ] 2.2 Crear `maestria/ia/fitness/reloj_inyectado.dart` que detecte `DateTime.now()` en el código de dominio; verificar que distingue una muestra con reloj oculto de una muestra con reloj recibido por parámetro.
- [ ] 2.3 Crear `maestria/ia/fitness/decision_exhaustiva.dart` que compruebe que un tipo sellado se maneja con decisión exhaustiva; verificar que falla con una cadena de `if` que deja un caso sin cubrir y pasa con el patrón exhaustivo.
- [ ] 2.4 Crear `maestria/ia/fitness/constructor_privado.dart` que compruebe que el value object usa constructor privado y factory; verificar que falla con un constructor público y pasa con la forma privada.

## 3. Katas de código generado

- [ ] 3.1 Crear la kata 01 sobre dependencia de infraestructura en dominio con `generado.dart`, `contrato.md`, `revision.md`, tres pistas, `verificar.dart` y referencia en `maestria/_referencia/ia/`; verificar que `dart run generado.dart` muestra el defecto, que el verificador vacío falla y que la referencia lo hace pasar.
- [ ] 3.2 Crear la kata 02 sobre reloj oculto con los mismos archivos; verificar que el verificador exige el identificador de la invariante de reloj y no revela cuál es al fallar.
- [ ] 3.3 Crear la kata 03 sobre value object con constructor público con los mismos archivos; verificar que la referencia usa constructor privado y que el verificador falla con el `generado.dart` original.
- [ ] 3.4 Crear la kata 04 sobre enum con campos opcionales en lugar de decisión exhaustiva con los mismos archivos; verificar que el verificador reconoce la cobertura exhaustiva solo en la referencia.

## 4. Checklist, integración y documentación

- [ ] 4.1 Crear el checklist de decisión con decisión, alternativa descartada, consecuencia y cuándo no aplicar; verificar que el verificador falla cuando falta el apartado de cuándo no aplicar y nombra el ausente sin proponer contenido.
- [ ] 4.2 Añadir una entrada por kata a `maestria/evidencia.json` y celdas de detección y decisión en `maestria/COMPETENCIAS.md`; verificar que `dart run maestria/progreso.dart --validar` termina con código 0 y que el informe marca como pendientes las katas no resueltas.
- [ ] 4.3 Ampliar `docs/MAESTRIA.md` con el flujo contrato, generación, revisión, los comandos de los fitness tests y los verificadores de las katas; verificar que cada comando documentado funciona desde la raíz del repositorio.
- [ ] 4.4 Comprobar que ninguna kata, fitness test, verificador ni informe importa `maestria/_referencia/ia/`; verificar con `grep -R "_referencia/ia" maestria/ia` que solo aparece en la documentación.
- [ ] 4.5 Verificar la compatibilidad con `dart analyze` y `dart test` y revisar con `git status --short` que los cambios se limitan a `maestria/` y `docs/MAESTRIA.md`; verificar que los dos comandos terminan sin errores y que no aparecen archivos modificados en `modules/`, `practicas/`, `proyectos/`, `lib/`, `test/`, `pubspec.yaml` ni `.github/`.
