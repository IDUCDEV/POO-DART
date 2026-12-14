// Capstone de arquitectura: API pública por capas.
//
//   domain/          reglas puras, sin dart:io ni dart:convert
//   application/     casos de uso y puertos
//   infrastructure/  adaptadores JSON, reloj y notificador
//   composicion.dart composition root

export 'capstone_arquitectura/application/ports.dart';
export 'capstone_arquitectura/application/servicio_gastos.dart';
export 'capstone_arquitectura/composicion.dart';
export 'capstone_arquitectura/domain/dinero.dart';
export 'capstone_arquitectura/domain/politica_aprobacion.dart';
export 'capstone_arquitectura/domain/solicitud_gasto.dart';
export 'capstone_arquitectura/infrastructure/adaptadores.dart';
