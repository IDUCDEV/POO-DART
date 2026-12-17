# Tasks

## 1. Convención y andamiaje

- [x] 1.1 Definir los identificadores estables de las ocho familias de defecto (por ejemplo `EQ-01`, `LSP-01`, `RELOJ-01`) y una plantilla de `respuesta.md` con los campos `ID`, `LINEA`, `PRINCIPIO`, `CONSECUENCIA`, `CORRECCION` y `PISTAS_USADAS`; verificar que la plantilla aparece en `docs/MAESTRIA.md` y que ningún enunciado indica qué identificador está presente.
- [x] 1.2 Crear la estructura `maestria/deteccion/casos/`, `maestria/deteccion/pistas/` y `maestria/_referencia/` con numeración de dos dígitos y nombre en kebab-case; verificar con `find maestria -type d` que los ocho casos tienen los tres directorios previstos.

## 2. Casos 01 a 04

- [x] 2.1 Caso 01 de igualdad sin `hashCode`: crear `caso.dart` con demo observable, `respuesta.md`, `parche.dart` sin corregir, tres pistas, `verificar.dart` con comprobaciones propias y la referencia en `maestria/_referencia/`; verificar que `dart run caso.dart` muestra el error, que el verificador falla nombrando el criterio y que el parche corregido lo hace pasar.
- [x] 2.2 Caso 02 de sustitución que rompe LSP: crear los mismos cinco archivos y la referencia; verificar que `dart analyze` no reporta issues y que el verificador distingue entre el parche inicial y el corregido.
- [x] 2.3 Caso 03 de `DateTime.now()` en dominio: crear los mismos archivos con un reloj inyectable como salida esperada; verificar que el verificador comprueba el valor del reloj recibido y no el reloj del sistema.
- [x] 2.4 Caso 04 de suscripción de stream sin cancelar: crear los mismos archivos con una demo que mantenga la suscripción activa; verificar que el verificador detecta la suscripción cancelada en el parche corregido y falla en el inicial.

## 3. Casos 05 a 08

- [x] 3.1 Caso 05 de `copyWith` superficial sobre objeto mutable: crear los cinco archivos y la referencia; verificar que el verificador comprueba la independencia de la copia y falla con el parche inicial.
- [x] 3.2 Caso 06 de constructor que evita la validación: crear los cinco archivos y la referencia; verificar que el verificador rechaza el estado inválido y que la referencia usa constructor privado con smart constructor.
- [x] 3.3 Caso 07 de dependencia de infraestructura en dominio: crear los cinco archivos y la referencia; verificar que el verificador detecta la importación prohibida en el parche inicial y no la encuentra en el corregido.
- [x] 3.4 Caso 08 de acceso inseguro a valor anulable: crear los cinco archivos y la referencia; verificar que el verificador comprueba el comportamiento con valores nulos y falla con el operador que lanza.

## 4. Integración y documentación

- [x] 4.1 Añadir una entrada por caso a `maestria/evidencia.json` y una celda de nivel de detección por competencia vinculada en `maestria/COMPETENCIAS.md`; verificar que `dart run maestria/progreso.dart --validar` termina con código 0 y que el informe marca como pendientes los casos no resueltos.
- [x] 4.2 Ampliar `docs/MAESTRIA.md` con el propósito de los casos, el formato de respuesta, el uso de pistas y los comandos de ejecución; verificar que cada comando documentado funciona desde la raíz del repositorio.
- [x] 4.3 Comprobar que ningún caso, parche, respuesta ni verificador importa `maestria/_referencia/`; verificar con `grep -R "_referencia" maestria/deteccion` que solo aparece en la documentación.
- [x] 4.4 Verificar la compatibilidad de la base con `dart analyze` y `dart test` y revisar con `git status --short` que los cambios se limitan a `maestria/` y `docs/MAESTRIA.md`; verificar que los tres comandos terminan sin errores y que no aparecen archivos modificados en `modules/`, `practicas/`, `proyectos/`, `lib/`, `test/`, `pubspec.yaml` ni `.github/`.
