# Dependencias Flutter (Clean Architecture) - proyecto cualquiera

Referencia de las dependencias usadas en `apps/mobile` de este proyecto, útil como base para aplicar Clean Architecture en otros proyectos Flutter.

## Entorno

- **Dart SDK:** `^3.11.0`
- **Flutter:** `^3.41.0`
- **App:** `mobile`

## Dependencias de producción (`dependencies`)

| Paquete | Versión | Uso / Rol en Clean Architecture |
|---|---:|---|
| `flutter` | SDK | Framework base de UI. |
| `flutter_localizations` | SDK | Localización i18n (capa presentation). |
| `cupertino_icons` | `^1.0.8` | Iconografía estilo iOS. |
| `flutter_bloc` | `^9.1.1` | Integración de BLoC/Cubit con Flutter (presentation). |
| `bloc` | `^9.2.1` | Núcleo de BLoC/Cubit para manejo de estado (presentation). |
| `equatable` | `^2.0.7` | Comparación por valor en Entities/States/Events (domain/presentation). |
| `fpdart` | `^1.2.0` | Programación funcional (`Either`, `Option`) para errores sin excepciones (domain/data). |
| `get_it` | `^8.0.3` | Service Locator para inyección de dependencias (composition root/DI). |
| `injectable` | `^2.5.3` | Anotaciones para registrar dependencias y generar configuración de DI sobre `get_it`. |
| `go_router` | `^14.8.1` | Enrutamiento declarativo y navegación (presentation/app). |
| `supabase_flutter` | `^2.12.4` | Cliente Supabase (auth, DB, storage) usado en data sources remotos (data). |
| `gotrue` | `^2.20.0` | Acceso directo a auth de Supabase/GoTrue cuando se requiere (data). |
| `http` | `^1.6.0` | Cliente HTTP para llamadas REST puntuales (data). |
| `internet_connection_checker_plus` | `^2.9.1+2` | Verificación de conectividad para manejo de red/offline (core/network). |
| `isar_community` | `^3.3.2` | Base de datos local NoSQL (data source local/cache). |
| `isar_community_flutter_libs` | `^3.3.2` | Librerías nativas de Isar para Flutter. |
| `path_provider` | `^2.1.1` | Rutas del sistema de archivos (soporte para storage local). |
| `flutter_dotenv` | `^5.2.1` | Carga de variables de entorno (`.env`) para configuración/secrets. |
| `intl` | `^0.20.2` | Formateo de fechas/números e internacionalización. |
| `package_info_plus` | `^8.3.0` | Información de versión/build de la app. |
| `url_launcher` | `^6.3.0` | Apertura de URLs/enlaces externos. |
| `pinput` | `^6.0.2` | Inputs tipo PIN/OTP (UI auth). |
| `image_picker` | `^1.1.2` | Selección de imágenes desde cámara/galería. |
| `screenshot` | `^3.0.0` | Captura de widgets como imagen. |
| `share_plus` | `^12.0.2` | Compartir contenido nativo (archivos/texto). |
| `gal` | `^2.3.2` | Guardar imágenes/videos en galería del dispositivo. |
| `cross_file` | `^0.3.5+4` | Abstracción de archivos multiplataforma (`XFile`). |
| `sentry_flutter` | `^9.28.0` | Monitoreo de errores y performance (observabilidad). |
| `open_filex` | `^4.7.0` | Abrir archivos con apps nativas del sistema. |
| `pub_semver` | `^2.2.1` | Comparación de versiones semánticas. |
| `flutter_launcher_icons` | `^0.14.4` | Generación de íconos de launcher (tooling de assets). |
| `plugin_platform_interface` | `^2.1.8` | Base para interfaces de plugins federados (soporte). |
| `url_launcher_platform_interface` | `^2.3.2` | Interfaz de plataforma para `url_launcher` (testing/compatibilidad). |
| `path_provider_platform_interface` | `^2.1.3` | Interfaz de plataforma para `path_provider` (testing/compatibilidad). |
| `test` | `^1.28.0` | Paquete de pruebas (nota: normalmente va en `dev_dependencies`). |

## Dependencias de desarrollo (`dev_dependencies`)

| Paquete | Versión | Uso |
|---|---:|---|
| `flutter_test` | SDK | Framework de pruebas de Flutter. |
| `bloc_test` | `^10.0.0` | Testing de Cubits/BLoCs. |
| `mocktail` | `^1.0.5` | Mocks para unit tests (sin codegen). |
| `very_good_analysis` | `^10.2.0` | Reglas estrictas de lint/análisis estático. |
| `bloc_lint` | `^0.3.6` | Lints específicos para BLoC/Cubit. |
| `build_runner` | `^2.4.7` | Code generation. |
| `isar_community_generator` | `^3.3.2` | Generador de esquemas/modelos Isar. |
| `injectable_generator` | `^2.6.2` | Generador de código para `injectable` (configuración automática de `get_it`). |
| `image_picker_platform_interface` | `^2.11.1` | Soporte para testear/mocking de `image_picker`. |
| `storage_client` | `^2.4.1` | Cliente de storage de Supabase (útil en tests/integraciones). |
| `cider` | `^0.1.0` | Utilidad para gestión de changelog/versionado. |

## Mapeo por capas (Clean Architecture)

### Domain (núcleo, sin Flutter/UI)
- `fpdart`: tipos funcionales (`Either`) para retornar `Failure` o éxito.
- `equatable`: entidades/value objects inmutables comparables.
- *Regla:* sin dependencias de Firebase/Supabase/HTTP/UI.

### Data (implementaciones y acceso a datos)
- `supabase_flutter` / `gotrue`: data sources remotos (auth, DB, storage).
- `http`: llamadas REST.
- `isar_community` (+ generator/libs): cache/persistencia local.
- `internet_connection_checker_plus`: estrategia online/offline.
- `flutter_dotenv`: configuración de entorno.
- `path_provider` / `cross_file`: manejo de archivos.

### Presentation (UI + estado)
- `flutter_bloc` / `bloc`: Cubit/BLoC.
- `go_router`: navegación.
- `equatable`: estados inmutables.
- Paquetes UI/utilidad: `pinput`, `image_picker`, `share_plus`, `screenshot`, `gal`, `open_filex`, `url_launcher`, `intl`.

### Core / Cross-cutting
- `get_it`: inyección de dependencias (service locator).
- `injectable` + `injectable_generator`: generación automática del registro de dependencias sobre `get_it` (módulos, `@injectable`, `@lazySingleton`, etc.).
- `sentry_flutter`: observabilidad/errores.
- `package_info_plus` / `pub_semver`: versión y compatibilidad.

## Stack resumido (patrón del proyecto)

- **Estado:** BLoC/Cubit (`bloc` + `flutter_bloc`)
- **DI:** GetIt (`get_it`) + Injectable (`injectable` / `injectable_generator`)
- **Routing:** GoRouter (`go_router`)
- **Error handling:** `fpdart` (`Either<Failure, T>`)
- **Backend:** Supabase (`supabase_flutter`)
- **Local DB/cache:** Isar Community (`isar_community`)
- **Testing:** `flutter_test` + `bloc_test` + `mocktail`
- **Linting:** `very_good_analysis` + `bloc_lint`

## Notas prácticas

- Mantener `domain` libre de paquetes de infraestructura.
- Los `Repository` del dominio definen contratos; en `data` se implementan con datasources (Supabase/Isar/HTTP).
- Registrar dependencias por capas en GetIt: `DataSource -> Repository -> UseCase -> Cubit/Bloc`.
- Con `injectable`, anotar clases (`@injectable`, `@lazySingleton`, `@module`, etc.) y generar `configureDependencies()` con `build_runner`.
- Usar `Either` en usecases/repositorios para evitar excepciones atravesando capas.
- `test` aparece en `dependencies` en este proyecto; lo habitual es moverlo a `dev_dependencies` salvo necesidad específica.

## Snippet para `pubspec.yaml` (GetIt + Injectable)

```yaml
dependencies:
  get_it: ^8.0.3
  injectable: ^2.5.3

dev_dependencies:
  build_runner: ^2.4.7
  injectable_generator: ^2.6.2
```

> Nota: las versiones de `injectable`/`injectable_generator` son una referencia base; conviene validar la versión vigente compatible con tu versión de Dart/Flutter antes de agregarlas.
