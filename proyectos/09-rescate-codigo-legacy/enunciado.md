# Proyecto 09 — Rescate de código legacy

## Contexto

Una gestoría usa desde hace años un motor de facturación que **funciona** pero nadie se atreve a tocar: un único método gigante valida, calcula, numera, construye y guarda la factura. Cada cambio de IVA o descuento obliga a leer 60 líneas y rezar para no romper el cálculo. La empresa quiere refactorizarlo **sin cambiar el comportamiento**.

Este proyecto invierte la dinámica de los anteriores: el `starter/` ya está en verde. El reto no es hacer que pase los tests, sino **mantenerlos verdes mientras mejoras el diseño**. Los tests son el contrato y no se pueden modificar.

Este proyecto integra: **tests como especificación**, refactoring seguro, extracción de método, eliminación de números mágicos, inyección de dependencias y nombres expresivos.

## Requisitos funcionales

1. Mantener la emisión de facturas para clientes normales y VIP.
2. Calcular la base sumando `cantidad × precioUnitario` de cada línea.
3. Aplicar un 10 % de descuento a los VIP **antes** del IVA.
4. Aplicar un IVA del 21 % sobre la base menos el descuento, truncando a centavos.
5. Numerar las facturas con el formato `FAC-AAAA-N`, usando el año del reloj.
6. Guardar la factura y permitir buscarla por número.
7. Rechazar facturas sin líneas, cantidades no positivas, precios no positivos y clientes sin nombre.

## Reglas del contrato

- Las facturas se numeran de forma única y creciente dentro de cada motor.
- El descuento VIP se trunca a centavos: una base de 9 céntimos descuenta 0.
- El IVA se trunca a centavos: 99 céntimos generan 20 de IVA, no 21.
- `Factura.total = base − descuento + iva` siempre.
- La factura copia la lista de líneas: mutar la lista original no la altera.
- Dos motores no comparten facturas.
- Todos los errores de validación son `FacturaException`.

## Requisitos no funcionales

- **No se pueden modificar los tests** de contrato ni los tipos compartidos de `lib/`.
- El comportamiento debe ser idéntico antes y después del refactor.
- El código refactorizado no puede usar `DateTime.now()` directamente: recibe un `Reloj`.
- Los porcentajes no pueden ser números mágicos dispersos: deben estar en configuración o constantes.
- Los métodos deben tener una responsabilidad clara y un tamaño legible.
- Limpio con `dart analyze` y verde con `dart test`, antes y después.

## Contrato compartido

```mermaid
classDiagram
  class MotorFacturacion {
    <<interface>>
    +emitir(cliente, lineas) Factura
    +buscar(numero) Factura
  }
  class Factura {
    +String numero
    +Cliente cliente
    +List~LineaFactura~ lineas
    +Dinero base
    +Dinero descuento
    +Dinero iva
    +Dinero total
  }
  class Cliente {
    +String id
    +String nombre
    +TipoCliente tipo
  }
  class LineaFactura {
    +String descripcion
    +int cantidad
    +Dinero precioUnitario
    +subtotalCentavos int
  }
  class Dinero {
    +int centavos
    +String moneda
  }
  MotorFacturacion ..> Factura
  Factura o-- Cliente
  Factura o-- LineaFactura
  LineaFactura --> Dinero
  Factura --> Dinero
```

## Antes y después

```mermaid
flowchart LR
  subgraph Legacy
    L1["emitir: 60 líneas"] --> L2["validar + calcular + numerar + guardar"]
    L2 --> L3["DateTime.now() oculto"]
    L3 --> L4["10, 21, 100 mágicos"]
  end
  subgraph Refactor
    R1["emitir: orquesta"] --> R2["_validarCliente"]
    R1 --> R3["_validarLineas"]
    R1 --> R4["_calcularBase"]
    R1 --> R5["_calcularDescuento"]
    R1 --> R6["_calcularIva"]
    R1 --> R7["_siguienteNumero con Reloj"]
  end
```

## Smells deliberados del starter

| Marca `SMELL` | Dónde | Qué hacer |
|---|---|---|
| Método gigante | `emitir` | Extraer validación, cálculo, numeración y persistencia |
| Números mágicos | `10`, `21`, `100` | Constantes o `ConfiguracionFacturacion` |
| Ramas duplicadas | Descuento VIP | Un único cálculo con retorno temprano |
| Dependencia oculta | `DateTime.now().year` | Inyectar `Reloj` |
| Cálculo inline | IVA y total | Métodos con nombre y pruebas del contrato |

El starter mantiene los `SMELL` como comentarios para que sepas qué eliminar. Al terminar, no debería quedar ninguno.

## Criterios de aceptación

- **Dado** el starter sin tocar, **cuando** se ejecuta `dart test test/proyectos/proyecto_09_rescate_test.dart`, **entonces** pasa en verde.
- **Dado** el starter refactorizado, **cuando** se ejecutan los mismos tests, **entonces** siguen pasando sin cambios.
- **Dado** un cliente VIP con base 2000, **entonces** el descuento es 200, el IVA 378 y el total 2178.
- **Dado** una base de 99, **entonces** el IVA es 20 y el total 119.
- **Cuando** se emiten dos facturas, **entonces** sus números son distintos y `buscar` devuelve la correcta.
- **Cuando** se muta la lista original de líneas, **entonces** la factura conserva las suyas.
- **Cuando** se revisa el código final, **entonces** no queda ningún `SMELL` ni `DateTime.now()`.
- **Cuando** se ejecuta `dart analyze`, **entonces** no hay issues.

## Punto de partida

- Ejecuta primero el contrato: `dart test test/proyectos/proyecto_09_rescate_test.dart` (debe estar verde).
- Refactoriza `starter/legacy.dart` sin tocar los tests.
- Compara con `solucion/legacy.dart` y `lib/proyectos/rescate_legacy.dart`.
- La solución de referencia muestra el destino: reloj inyectado, configuración explícita y métodos pequeños.
