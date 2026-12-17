# Contrato de referencia — kata 01

## INTENCION

Calcular el importe de una tarifa a partir de los datos de la solicitud, sin depender del entorno del proceso.

## INVARIANTES

Con los mismos datos de entrada el importe es siempre el mismo; la capa de dominio no lee variables de entorno.

## LIMITES

La capa de dominio no importa `dart:io` ni `dart:convert`. Las dependencias de infraestructura se inyectan desde la composición.

## CRITERIOS

El fitness test de imports prohibidos falla sobre el código generado y pasa sobre una versión que recibe la tarifa por parámetro.
