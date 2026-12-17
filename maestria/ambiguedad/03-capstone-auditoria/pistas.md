# Pistas — ejercicio 03

Consúltalas de una en una, de la general a la concreta. Ninguna contiene la implementación completa.

## Pista 1

La fachada no pertenece al dominio. Puede importar el barril público del capstone y usar los tipos que ya existen allí.

## Pista 2

`Aprobada` ya trae la fecha y el aprobador. La fachada solo decide cuándo crear un evento y dónde escribirlo; el servicio sigue siendo la fuente de la decisión.

## Pista 3

`Almacen` tiene `leer` y `escribir`. La consulta puede reconstruir los eventos desde ese texto, y debe comprobar el perfil antes de devolverlos.
