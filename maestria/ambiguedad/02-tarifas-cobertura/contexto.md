# Contexto — tarifas con cobertura nueva

Este ejercicio se ancla a `proyectos/08-motor-tarifas-envio` y a su contrato en `test/proyectos/proyecto_08_tarifas_test.dart`. No copies el motor: la fachada nueva reutiliza sus tipos públicos.

## API de referencia que debe permanecer compatible

- `Result<T>`, `Ok<T>` y `Err<T>`: los fallos son datos con `Fallo(codigo, mensaje, campo)`.
- `Dinero(centavos, moneda)`, `Peso.crear(gramos)` y `kilosFacturables`.
- `Zona` con `centro`, `norte`, `sur` e `internacional`; `Direccion.crear` valida calle y código postal.
- `TarifaBase.estandar` con tarifa por zona, precio por kilo y recargo express.
- `CalculadoraTarifa` y `ServicioEnvios.cotizar`: hoy la cobertura por defecto incluye centro, norte y sur.

## Reglas vigentes

- La calculadora rechaza una zona fuera de cobertura con `Err(Fallo('fuera_cobertura', ...))`.
- El precio es base por zona más `porKilo * kilosFacturables`, con recargo express y decoradores opcionales.
- Un peso menor o igual a cero, o mayor a 50000 gramos, se devuelve como `Err` del smart constructor.
- El test del proyecto es el contrato anterior: debe seguir en verde sin editarlo.

## Alcance del cambio

Se pide una fachada que acepte zonas como texto y atienda una zona adicional con reglas propias, mientras las zonas conocidas siguen delegando en `ServicioEnvios`. La fachada recibe la configuración de la zona nueva y devuelve siempre un `Result<Dinero>`.
