# Tier de maestría

Este tier responde a una pregunta que la ruta de aprendizaje no responde por sí sola: **¿qué dominio de verdad tengo?** La ruta 01-25 y los proyectos 01-10 dicen qué contenidos existen; la matriz de competencias dice qué comportamiento observable demuestra cada nivel.

No es un contenido nuevo que sustituya a los módulos: es una capa de medición que se apoya en los ejemplos, las prácticas y los proyectos ya presentes, sin modificarlos.

## Ver tu progreso

Desde la raíz del repositorio:

```bash
dart run maestria/progreso.dart
```

El comando lee `maestria/evidencia.json`, ejecuta los verificadores disponibles e imprime una fila por competencia con el nivel alcanzado y la siguiente evidencia. N1 y N2 se apoyan en demos y tests del repositorio; N3, N4 y N5 están reservados a los cambios posteriores del tier y aparecen como **pendientes** mientras sus verificadores no existan.

Un verificador que no supera su criterio se marca como «no superada». El informe no muestra la salida de los verificadores ni fragmentos de implementaciones de referencia.

Para comprobar que el manifiesto y la matriz siguen siendo coherentes:

```bash
dart run maestria/progreso.dart --validar
```

Ambos comandos funcionan desde la raíz y solo usan la SDK de Dart.

## Cómo se organiza

| Archivo | Para qué sirve |
|---|---|
| `maestria/COMPETENCIAS.md` | Matriz N1-N5 por competencia y tabla de cobertura de los 35 temas |
| `maestria/evidencia.json` | Manifiesto: competencia, nivel, verificador y criterio observable |
| `maestria/progreso.dart` | Informe de progreso y validación del manifiesto |

Los niveles significan siempre lo mismo: **N1 reconocer, N2 reproducir, N3 detectar, N4 decidir, N5 transferir**. El orden va de menor a mayor autonomía.

## Relación con la ruta existente

- Los módulos `01-25` aportan el concepto y un ejemplo ejecutable. Sus temas aparecen en la matriz con su identificador exacto.
- Las prácticas `01-25` y sus tests en `test/practicas/` aportan la evidencia de reproducción.
- Los proyectos `01-10` y sus tests en `test/proyectos/` aportan la evidencia de integración.
- `docs/RUTA-EXTENDIDA.md` y `docs/PROYECTOS-EXTENDIDOS.md` siguen siendo la guía de contenidos; este documento es la guía de medición.

La verificación base del repositorio no cambia:

```bash
dart analyze
dart test
```

## Cómo usar la matriz

1. Abre `maestria/COMPETENCIAS.md` y elige una fila.
2. Ejecuta `dart run maestria/progreso.dart` para ver qué nivel tienes ya demostrado.
3. Mira la celda del siguiente nivel: describe la acción que debes realizar y el artefacto que la demuestra.
4. Cuando los verificadores de detección, decisión y transferencia estén disponibles, sus comandos se documentarán aquí y el informe dejará de marcarlos como pendientes.

La matriz no puntúa horas ni lecturas: solo artefactos verificables.
