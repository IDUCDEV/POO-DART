# Contrato de referencia — kata 04

## INTENCION

Asignar una etiqueta a cada estado de una solicitud sin dejar variantes sin respuesta.

## INVARIANTES

Toda variante declarada produce una etiqueta explícita; no existe un valor de reserva que oculte una variante nueva.

## LIMITES

La decisión se expresa sobre el tipo, no sobre campos opcionales que puedan faltar.

## CRITERIOS

Un `switch` exhaustivo cubre todas las variantes; el fitness test de decisión exhaustiva falla con la cadena de `if` del generado.
