# Diagrama de referencia — ejercicio 04

```mermaid
flowchart TD
  subgraph Infraestructura
    I[AdaptadorGastosJson]
  end
  subgraph Aplicación
    A[ServicioGastos]
    R[RepositorioGastos]
  end
  subgraph Dominio
    D[SolicitudGasto]
    P[PoliticaAprobacion]
  end
  I --> A
  I -.-> R
  A --> R
  A --> P
  A --> D
```
