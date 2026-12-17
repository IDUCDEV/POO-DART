# Ejemplo completado de contrato de generación

## INTENCION

Calcular el importe de una suscripción a partir de una fecha de alta y una fecha de consulta recibidas por parámetro, sin depender del momento en que se ejecute el programa.

## INVARIANTES

El resultado depende solo de los argumentos. Si la fecha de consulta está dentro de los treinta días posteriores al alta, el estado es `Vigente`; en cualquier otro caso, `Vencida`.

## LIMITES

El código de dominio no importa `dart:io` ni `dart:convert`. El reloj, si hace falta, se recibe por parámetro. No se abre un archivo ni se consulta una variable de entorno.

## CRITERIOS

Con alta `2020-01-01` y consulta `2020-01-10`, el resultado es `Vigente` siempre, independientemente de la fecha del sistema. Una comprobación por texto detecta `DateTime.now()` en la ruta de dominio.
