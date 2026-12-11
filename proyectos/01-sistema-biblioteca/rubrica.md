# Rúbrica — Proyecto 01: Sistema de biblioteca

Marca cada criterio al revisar tu solución. Cada bloque vale hasta el máximo indicado.

## Modelado de dominio (25)

- [ ] Existen `Libro`, `Socio`, `Prestamo` con campos coherentes (5)
- [ ] `ISBN`, `SocioId` y `Dinero` son value objects con `==` y `hashCode` (10)
- [ ] `EstadoPrestamo` es `sealed` con `PrestamoActivo`, `PrestamoVencido`, `PrestamoDevuelto` (10)

## Reglas de negocio (30)

- [ ] No se presta un libro o a un socio inexistente (5)
- [ ] Se respeta la disponibilidad de ejemplares (5)
- [ ] Se respeta el límite de préstamos por socio (5)
- [ ] El estado del préstamo se calcula con un `Reloj` inyectable (5)
- [ ] La devolución en plazo no genera multa (5)
- [ ] La devolución tardía calcula días de retraso correctamente (5)

## Patrones y diseño (20)

- [ ] `MultaPolicy` es una interfaz y hay al menos dos implementaciones (10)
- [ ] `Biblioteca` orquesta repositorios sin exponer estado mutable interno (10)

## Serialización (10)

- [ ] `Libro.toJson`/`Libro.fromJson` hacen round-trip y validan campos (5)
- [ ] El catálogo se serializa y se carga desde JSON (5)

## Errores de dominio (5)

- [ ] Se usan excepciones específicas (`LibroNoEncontradoException`, etc.) (5)

## Calidad y verificación (10)

- [ ] `dart analyze` no reporta issues (5)
- [ ] Los tests de referencia pasan con `dart test` (5)

## Total: 100
