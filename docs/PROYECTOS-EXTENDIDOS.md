# Proyectos extendidos 07-10 — Arquitectura aplicada

Continuación de los proyectos 01-06 y de los módulos 22-25. Aquí no se aprende
sintaxis nueva: se aplican las decisiones de diseño de la ruta extendida a
problemas con más piezas, más reglas y más presión para no romper nada.

Cada proyecto es **aditivo**: no modifica los proyectos 01-06, la librería
existente ni la suite base. Los tests de referencia viven en `test/proyectos/`
y las demos y starters en `proyectos/`. La suite del repositorio sigue en verde
aunque tu starter esté sin terminar.

## Prerrequisitos recomendados

- `22-inyeccion-dependencias-composicion` para composición y dependencias explícitas.
- `23-arquitectura-capas-puertos-adaptadores` para separar dominio, aplicación e infraestructura.
- `24-errores-como-valores-invariantes` para `Result`, fallos y smart constructors.
- `25-patrones-estructurales-comportamiento` para especificación, decorador y adapter.
- Proyectos 01-06 para el ritmo de enunciado, rúbrica, starter y demo.

No son obligatorios, pero cada proyecto asume esas ideas.

## Proyectos

| Proyecto | Tema | Qué integra |
|---|---|---|
| `07-servicio-suscripciones` | Inyección de dependencias y puertos | `Reloj`, `PasarelaPago`, `RepositorioSuscripciones` y `Notificador` sustituibles; `ServicioSuscripciones` y `ContenedorSuscripciones` |
| `08-motor-tarifas-envio` | `Result`, invariantes y patrones | Errores como valores, smart constructors, especificaciones combinables, decoradores de precio y cotización sin excepciones |
| `09-rescate-codigo-legacy` | Refactoring con contrato | Tests como especificación, método gigante, números mágicos, dependencia oculta de `DateTime.now()` y reloj inyectado |
| `10-capstone-arquitectura` | Arquitectura completa | Dominio, aplicación, infraestructura, composition root, persistencia JSON y fitness test de imports |

## Qué contiene cada proyecto

| Pieza | Ruta | Para qué |
|---|---|---|
| Enunciado | `proyectos/NN-tema/enunciado.md` | Contexto, requisitos, reglas, Mermaid y criterios de aceptación |
| Rúbrica | `proyectos/NN-tema/rubrica.md` | Criterios con pesos que suman 100 |
| Starter | `proyectos/NN-tema/starter/` | Punto de partida con `TODO` y `UnimplementedError` |
| Verificador | `proyectos/NN-tema/starter/verificar_starter.dart` | Comprueba tu entrega sin tocar `dart test` (07, 08 y 10) |
| Solución | `proyectos/NN-tema/solucion/` | Demo ejecutable del resultado esperado |
| Implementación de referencia | `lib/proyectos/` | Código compartido por tests, demos y starters |
| Tests | `test/proyectos/` | Contrato ejecutable de cada proyecto |

El proyecto 09 es la excepción deliberada: su `starter/legacy.dart` ya pasa el
contrato. El reto es refactorizarlo **sin cambiar el comportamiento** y sin
tocar los tests. No tiene verificador porque el propio test es la verificación.

El proyecto 10 reparte el starter en tres archivos (`domain.dart`,
`application.dart` e `infrastructure.dart`) para que las fronteras sean
visibles desde el primer minuto.

## Comandos

```bash
# Demos de referencia
dart run proyectos/07-servicio-suscripciones/solucion/suscripciones.dart
dart run proyectos/08-motor-tarifas-envio/solucion/tarifas.dart
dart run proyectos/09-rescate-codigo-legacy/solucion/legacy.dart
dart run proyectos/10-capstone-arquitectura/solucion/capstone.dart

# Verificadores de starter (07, 08 y 10)
dart run proyectos/07-servicio-suscripciones/starter/verificar_starter.dart
dart run proyectos/08-motor-tarifas-envio/starter/verificar_starter.dart
dart run proyectos/10-capstone-arquitectura/starter/verificar_starter.dart

# Contrato del proyecto 09 (legacy + referencia)
dart test test/proyectos/proyecto_09_rescate_test.dart

# Verificación del repositorio
dart analyze
dart test
```

Un verificador imprime `OK` y termina con `exitCode 0` cuando la entrega está
completa. Mientras queden `TODO`, lista los fallos y termina con `exitCode 1`.

## Salidas esperadas

| Comando | Salida esperada |
|---|---|
| Demo 07 | `Alta`, `Renovada`, `Cobros registrados: 2`, `Cancelada`, `Vencidas` y notificaciones por destinatario |
| Demo 08 | `Centro 2 kg: ... 7.65 EUR`, `Peso inválido: fallo peso_invalido`, `Internacional: fallo fuera_cobertura` |
| Demo 09 | `FAC-2026-1` y `FAC-2026-2` con base, descuento, IVA y total; búsqueda y `FacturaException` |
| Demo 10 | `G-001` aprobada, `G-002` pendiente y luego aprobada, rechazo de `G-003` y recarga de 3 gastos |
| Verificador 07/08/10 resuelto | `OK: proyecto NN completo.` y `exitCode 0` |
| Verificador 07/08/10 sin resolver | Lista de fallos y `exitCode 1` |
| `dart test` | `All tests passed!` |

## Cómo practicar

1. Lee `enunciado.md` y localiza las reglas de negocio y los criterios de aceptación.
2. Completa el starter. Puedes ejecutar el verificador tantas veces como quieras.
3. Ejecuta los tests del proyecto para comparar tu entrega con el contrato.
4. Compara con `solucion/` y con la implementación de referencia en `lib/proyectos/`.
5. Usa `rubrica.md` para autoevaluarte antes de dar el proyecto por terminado.

Para el proyecto 09, el orden cambia: ejecuta primero el test, refactoriza, y
vuelve a ejecutarlo. Si el contrato sigue verde, el comportamiento se ha
preservado. Los comentarios `SMELL` indican qué eliminar; al terminar no debería
quedar ninguno.

Para el proyecto 10, el fitness test del dominio es parte de la entrega. Si
importas `dart:io`, `dart:convert` o una capa externa desde el dominio, la suite
falla aunque el negocio funcione.

## Relación con los módulos 22-25

| Módulo | Dónde se aplica en 07-10 |
|---|---|
| 22 — Inyección de dependencias | Puertos y `ContenedorSuscripciones` (07); composition root (10) |
| 23 — Capas, puertos y adaptadores | Repositorios y pasarela (07); capas y fitness test (10) |
| 24 — Errores como valores | `Result`, `Fallo` y smart constructors (08) |
| 25 — Patrones | Especificaciones y decoradores (08); adapter JSON (10) |

Después de estos proyectos, el siguiente paso natural es refactoring de código
legacy y testing como especificación, que es exactamente lo que propone el 09.

## Diseño del tier

- **07** enseña a sustituir colaboradores sin tocar el caso de uso.
- **08** enseña a devolver fallos como datos y a componer reglas y precios.
- **09** invierte la dinámica: el código ya funciona y el reto es mejorarlo sin romperlo.
- **10** junta todo con fronteras explícitas y una prueba que las protege.

Los cuatro proyectos comparten la misma estructura de entrega que 01-06 para que
puedas moverte entre ellos sin reaprender el formato.
