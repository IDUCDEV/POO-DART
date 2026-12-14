// Composition root del capstone: el único lugar que conoce las tres capas.

import 'application/ports.dart';
import 'application/servicio_gastos.dart';
import 'domain/dinero.dart';
import 'domain/politica_aprobacion.dart';
import 'infrastructure/adaptadores.dart';

class ComposicionGastos {
  final Reloj reloj;
  final RepositorioGastos repositorio;
  final Notificador notificador;
  final ServicioGastos servicio;

  ComposicionGastos({
    required this.reloj,
    required this.repositorio,
    required this.notificador,
    PoliticaAprobacion? politica,
  }) : servicio = ServicioGastos(
          repositorio: repositorio,
          reloj: reloj,
          notificador: notificador,
          politica: politica ?? const UmbralAprobacion(Dinero(10000, 'EUR')),
        );

  /// Todo en memoria: ideal para tests y demos.
  factory ComposicionGastos.enMemoria({
    Reloj? reloj,
    Notificador? notificador,
    PoliticaAprobacion? politica,
  }) =>
      ComposicionGastos(
        reloj: reloj ?? RelojFijo(DateTime.utc(2026, 1, 1)),
        repositorio: RepositorioGastosEnMemoria(),
        notificador: notificador ?? NotificadorEnMemoria(),
        politica: politica,
      );

  /// Persistencia JSON sobre cualquier `Almacen`.
  factory ComposicionGastos.persistente({
    required Almacen almacen,
    Reloj? reloj,
    Notificador? notificador,
    PoliticaAprobacion? politica,
  }) =>
      ComposicionGastos(
        reloj: reloj ?? RelojFijo(DateTime.utc(2026, 1, 1)),
        repositorio: RepositorioGastosJson(almacen),
        notificador: notificador ?? NotificadorEnMemoria(),
        politica: politica,
      );

  /// Reloj real, archivo y consola.
  factory ComposicionGastos.produccion({
    required String ruta,
    PoliticaAprobacion? politica,
  }) =>
      ComposicionGastos(
        reloj: const RelojSistema(),
        repositorio: RepositorioGastosJson(AlmacenArchivo(ruta)),
        notificador: const NotificadorConsola(),
        politica: politica,
      );
}
