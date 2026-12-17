import 'dart:io';

import 'package:dart_poo_lab/proyectos/capstone_arquitectura.dart';

import '../verificacion_comun.dart';
import 'entrega.dart' as entrega;

Future<void> main() async {
  final Uri base = Platform.script.resolve('./');
  final Directory raiz = Directory.fromUri(Platform.script.resolve('../../../'));
  final VerificacionAmbiguedad verificacion =
      VerificacionAmbiguedad('Ejercicio 03 — capstone con auditoría');

  verificacion.comprobarPreguntas(base);
  verificacion.comprobarAdr(base);
  final bool contrato = await verificacion.verificarContrato(
    raiz,
    'test/proyectos/proyecto_10_capstone_arquitectura_test.dart',
  );
  if (!contrato) {
    verificacion.terminar();
  }

  verificacion.comprobar('la entrega usa solo la API pública del capstone', () {
    final String codigo = File.fromUri(base.resolve('entrega.dart'))
        .readAsStringSync();
    return !RegExp(r"import\s+'[^']*capstone_arquitectura/")
        .hasMatch(codigo);
  });

  final DateTime momento = DateTime.utc(2026, 3, 1, 10);
  final Almacen almacen = AlmacenEnMemoria();
  final ComposicionGastos composicion = ComposicionGastos.enMemoria(
    reloj: RelojFijo(momento),
  );
  final entrega.AuditoriaAprobaciones auditoria =
      entrega.AuditoriaAprobaciones(almacen: almacen);

  verificacion.comprobar('una aprobación automática no genera evento', () {
    auditoria.crear(
      composicion,
      empleadoId: 'e1',
      concepto: 'Comida',
      categoria: Categoria.comida,
      importe: Dinero(5000, 'EUR'),
    );
    return almacen.leer() == null;
  });

  final SolicitudGasto pendiente = auditoria.crear(
    composicion,
    empleadoId: 'e2',
    concepto: 'Vuelo',
    categoria: Categoria.viaje,
    importe: Dinero(50000, 'EUR'),
  );

  verificacion.comprobar('la aprobación manual registra autor y fecha', () {
    final List<entrega.EventoAuditoria> eventos = auditoria.aprobar(
      composicion,
      pendiente.id,
      aprobador: 'Ana',
    );
    return eventos.length == 1 &&
        eventos.single.gastoId == pendiente.id &&
        eventos.single.aprobador == 'Ana' &&
        eventos.single.fecha == momento;
  });
  verificacion.comprobar('el registro persiste y solo lo lee auditor', () {
    return almacen.leer() != null &&
        auditoria.consultar('auditor').length == 1 &&
        auditoria.consultar('empleado').isEmpty;
  });

  verificacion.terminar();
}
