# Reto 19 - Serialización JSON

## Objetivo
Serializar y reconstruir una jerarquía de eventos con validación y discriminador.

## Consigna
1. Implementa en `lib/practicas/solucion_19_serializacion_json.dart`:
   - `Evento` como clase `sealed` con `tipo`, `toJson()`, `toJsonTexto()` y los estáticos `fromJson(Map<String, Object?>)` y `desdeJsonTexto(String)`;
   - `InicioSesion` (`usuario`, `momento`) con `tipo = 'inicio_sesion'`;
   - `Compra` (`productoId`, `cantidad`, `totalCentavos`) con `tipo = 'compra'`;
   - `FormatoEventoInvalidoException` para JSON malformado, campos ausentes, tipos incorrectos o fechas inválidas.
2. `fromJson` debe elegir la subclase según el campo `tipo` y lanzar la excepción de dominio si es desconocido.
3. Crea `practicas/19-serializacion-json/solucion.dart` que importe la API y demuestre el round-trip y un error controlado.

## Criterios de aceptación
- `toJsonTexto` genera un JSON con el campo `tipo`.
- `desdeJsonTexto(evento.toJsonTexto())` devuelve la subclase correcta y conserva sus campos.
- Un JSON malformado, sin `tipo`, con tipo desconocido o con campos inválidos lanza `FormatoEventoInvalidoException`.
- Las fechas se conservan con precisión ISO-8601.
- La solución se ejecuta con `dart run`.
