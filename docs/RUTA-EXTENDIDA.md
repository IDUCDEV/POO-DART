# Ruta extendida 22-25 — Diseño y arquitectura

Continuación de la ruta 01-21. Estos módulos no añaden sintaxis nueva: trabajan las
decisiones de diseño que sostienen el código cuando el proyecto crece y cuando parte
del código lo genera una IA.

## Prerrequisitos recomendados

- `06-mixins-y-extensions` y `07-clases-abstractas-sealed` para contratos y jerarquías.
- `09-composicion-y-solid` para composición, SRP y DIP.
- `14-igualdad-inmutabilidad-value-objects` para modelar valores.
- `20-testing-y-dobles-de-prueba` para entender por qué la sustitución importa.

No son obligatorios, pero cada módulo asume esas ideas.

## Módulos

| Módulo | Tema | Qué te llevas |
|---|---|---|
| `22-inyeccion-dependencias-composicion` | Inyección por constructor y composition root | Dependencias explícitas y colaboradores sustituibles |
| `23-arquitectura-capas-puertos-adaptadores` | Capas, puertos y adaptadores | Límites entre dominio, aplicación e infraestructura |
| `24-errores-como-valores-invariantes` | `Result`, smart constructors e invariantes | Fallos como datos y estados ilegales imposibles |
| `25-patrones-estructurales-comportamiento` | Builder, decorator, adapter, command, especificación | Cuándo aplicar un patrón y cuándo no |

## Comandos

```bash
# Ejemplos
dart run modules/22-inyeccion-dependencias-composicion/ejemplo.dart
dart run modules/23-arquitectura-capas-puertos-adaptadores/ejemplo.dart
dart run modules/24-errores-como-valores-invariantes/ejemplo.dart
dart run modules/25-patrones-estructurales-comportamiento/ejemplo.dart

# Soluciones de referencia
dart run practicas/22-inyeccion-dependencias-composicion/solucion.dart
dart run practicas/23-arquitectura-capas-puertos-adaptadores/solucion.dart
dart run practicas/24-errores-como-valores-invariantes/solucion.dart
dart run practicas/25-patrones-estructurales-comportamiento/solucion.dart

# Verificación del repositorio
dart analyze
dart test
```

## Cómo practicar

Cada práctica tiene tres piezas:

1. `reto.md`: consigna y criterios de aceptación.
2. `entrega.dart`: tu implementación. Empieza con `UnimplementedError`.
3. `verificar_entrega.dart`: comprueba tu entrega sin tocar la suite del repositorio.

```bash
dart run practicas/22-inyeccion-dependencias-composicion/verificar_entrega.dart
```

La `solucion.dart` y los tests de `test/practicas/` validan la solución de referencia;
no dependen de tu progreso. Por eso `dart test` sigue en verde aunque tu entrega esté
sin terminar.

## Relación con los proyectos aplicados

Los proyectos 01-06 ya usan estas ideas de forma implícita: repositorios, políticas de
comisión, relojes inyectables y eventos. Este tier pone nombre y criterio a esas
decisiones. Después de los módulos, vuelve a un proyecto y busca dónde están el
composition root, los puertos y los errores de dominio.

## Siguiente paso

Cuando domines 22-25, los cambios naturales son refactoring de código legacy y
testing como especificación. Se incorporarán en un cambio posterior.
