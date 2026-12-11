# Rúbrica — Proyecto 06: Capstone guiado (dominio bancario)

## Modelado (20)

- [ ] Value objects `CuentaId` y `Dinero` con igualdad estructural (10)
- [ ] `EstadoCuenta` sellado con tres estados (10)

## Reglas de cuenta (20)

- [ ] Depósitos y retiros validan monto y saldo (10)
- [ ] Bloqueo, reactivación y cierre respetan las transiciones (10)

## Transferencias y comisiones (25)

- [ ] `ComisionPolicy` con al menos dos implementaciones (10)
- [ ] La transferencia debita `monto + comisión` y acredita el monto (10)
- [ ] Se rechaza origen igual a destino (5)

## Idempotencia (10)

- [ ] Repetir la clave devuelve el movimiento original sin mover saldo (10)

## Movimientos y JSON (15)

- [ ] `Movimiento` sellado con `Deposito`, `Retiro` y `Transferencia` (10)
- [ ] Round-trip polimórfico y validación con `FormatException` (5)

## Errores de dominio (5)

- [ ] Excepciones específicas y mensajes claros (5)

## Calidad y verificación (5)

- [ ] `dart analyze` sin issues (2)
- [ ] Tests de referencia en verde (3)

## Total: 100
