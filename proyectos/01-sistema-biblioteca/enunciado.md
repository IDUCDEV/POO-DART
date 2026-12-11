# Proyecto 01 — Sistema de biblioteca

## Contexto

Una biblioteca municipal quiere digitalizar el control de préstamos. Necesita registrar su catálogo y sus socios, prestar ejemplares con un plazo fijo, calcular multas por retraso y persistir el catálogo en JSON. El sistema es una librería Dart verificable con tests; no requiere interfaz gráfica.

Este proyecto integra: modelado de dominio, value objects, estados `sealed`, reglas de negocio, el patrón **Strategy** (política de multas) y serialización JSON.

## Requisitos funcionales

1. Registrar libros (ISBN, título, autor, ejemplares totales) y socios (id, nombre).
2. Consultar ejemplares disponibles de un libro (totales − préstamos activos).
3. Prestar un ejemplar a un socio con un plazo configurable (por defecto 14 días).
4. Devolver un préstamo y calcular la multa aplicando la política configurada.
5. Listar los préstamos activos de un socio.
6. Serializar y cargar el catálogo en JSON.

## Reglas de negocio

- No se puede prestar un libro o a un socio inexistente.
- No se puede prestar si no quedan ejemplares disponibles.
- Un socio no puede superar `maxPrestamosPorSocio` préstamos activos.
- El estado de un préstamo es **activo**, **vencido** o **devuelto**.
- Devuelto: el estado se fija con la fecha de devolución.
- Vencido: pasada la fecha de vencimiento; los días de retraso se calculan respecto a esa fecha.
- La multa se calcula con una `MultaPolicy` sobre la tarifa diaria y los días de retraso.
- Devolver un préstamo inexistente o ya devuelto es un error de dominio.

## Requisitos no funcionales

- Solo SDK de Dart (`dart:convert` para JSON). Sin dependencias nuevas.
- Fechas deterministas mediante un `Reloj` inyectable.
- Todo verificable con `dart test` y limpio con `dart analyze`.

## Modelo (diagrama de clases)

```mermaid
classDiagram
  class Biblioteca {
    +registrarLibro(Libro)
    +registrarSocio(Socio)
    +ejemplaresDisponibles(ISBN) int
    +prestar(ISBN, SocioId) Prestamo
    +devolver(String) Dinero
    +prestamosDe(SocioId) List~Prestamo~
    +catalogoAJson() String
  }
  class Libro {
    +ISBN isbn
    +String titulo
    +String autor
    +int ejemplaresTotales
    +toJson()
    +fromJson()
  }
  class Socio {
    +SocioId id
    +String nombre
  }
  class Prestamo {
    +String id
    +fechaPrestamo
    +fechaVencimiento
    +estado(Reloj) EstadoPrestamo
    +devolver(DateTime) Prestamo
  }
  class EstadoPrestamo {
    <<sealed>>
  }
  class PrestamoActivo
  class PrestamoVencido
  class PrestamoDevuelto
  class MultaPolicy {
    <<interface>>
    +calcular(int, Dinero) Dinero
  }
  class MultaLineal
  class MultaConTope
  class Reloj {
    <<interface>>
    +ahora() DateTime
  }
  Biblioteca o-- Libro
  Biblioteca o-- Socio
  Biblioteca o-- Prestamo
  Prestamo --> EstadoPrestamo
  EstadoPrestamo <|-- PrestamoActivo
  EstadoPrestamo <|-- PrestamoVencido
  EstadoPrestamo <|-- PrestamoDevuelto
  Biblioteca --> MultaPolicy
  MultaPolicy <|.. MultaLineal
  MultaPolicy <|.. MultaConTope
  Biblioteca --> Reloj
```

## Estados del préstamo

```mermaid
stateDiagram-v2
  [*] --> Activo: prestar
  Activo --> Vencido: pasa la fecha de vencimiento
  Activo --> Devuelto: devolver (multa 0)
  Vencido --> Devuelto: devolver (multa por días)
  Devuelto --> [*]
```

## Flujo de préstamo y devolución

```mermaid
sequenceDiagram
  actor S as Socio
  participant B as Biblioteca
  participant P as Prestamo
  participant M as MultaPolicy
  S->>B: prestar(isbn, socioId)
  B->>B: validar libro, socio, ejemplares y límite
  B-->>S: Prestamo (activo)
  S->>B: devolver(prestamoId)
  B->>P: estado(reloj)
  alt vencido
    P-->>B: PrestamoVencido(diasRetraso)
    B->>M: calcular(diasRetraso, tarifa)
    M-->>B: Dinero (multa)
  else en plazo
    B->>M: calcular(0, tarifa)
    M-->>B: Dinero(0)
  end
  B-->>S: Dinero (multa)
```

## Criterios de aceptación

- **Dado** un libro con 2 ejemplares, **cuando** se presta 2 veces, **entonces** `ejemplaresDisponibles` es 0 y el tercer préstamo lanza `SinEjemplaresException`.
- **Dado** un socio con límite 2, **cuando** pide un tercer préstamo, **entonces** lanza `LimitePrestamosException`.
- **Dado** un préstamo devuelto antes del vencimiento, **entonces** la multa es `Dinero(0, ...)`.
- **Dado** un préstamo devuelto 6 días tarde, **entonces** la multa es `tarifaDiaria * 6` (o el tope si aplica).
- **Dado** una fecha posterior al vencimiento, **entonces** `estado` devuelve `PrestamoVencido` con los días de retraso.
- **Dado** el catálogo serializado, **cuando** se carga de nuevo, **entonces** conserva ISBN, título, autor y ejemplares.

## Punto de partida

- Completa `starter/biblioteca.dart` guiándote por este enunciado y la rúbrica.
- Compara tu solución con `solucion/biblioteca.dart` y con la API de referencia en `lib/proyectos/biblioteca.dart`.
- Los tests de referencia viven en `test/proyectos/proyecto_01_biblioteca_test.dart`.
