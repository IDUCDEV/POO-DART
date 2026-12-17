# Contrato de referencia — kata 02

## INTENCION

Determinar la vigencia de una suscripción usando la fecha de alta y la fecha de consulta recibidas.

## INVARIANTES

El resultado depende solo de esos dos argumentos; una fecha recibida dentro de los treinta días posteriores al alta es `Vigente`.

## LIMITES

El dominio no consulta la hora del sistema. Si necesita tiempo, recibe un reloj por parámetro.

## CRITERIOS

Con alta `2020-01-01` y consulta `2020-01-10` el resultado es `Vigente` siempre. El fitness test de reloj inyectado detecta `DateTime.now()` en la ruta de dominio.
