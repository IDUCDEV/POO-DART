// Capa de aplicación: puertos que la infraestructura debe implementar.

import '../domain/solicitud_gasto.dart';

abstract interface class Reloj {
  DateTime ahora();
}

abstract interface class Notificador {
  void enviar({required String destino, required String mensaje});
}

abstract interface class RepositorioGastos {
  void guardar(SolicitudGasto solicitud);

  SolicitudGasto? buscar(String id);

  List<SolicitudGasto> listar();

  List<SolicitudGasto> porEmpleado(String empleadoId);
}

/// Almacén de texto: la persistencia JSON no conoce archivos ni red.
abstract interface class Almacen {
  String? leer();

  void escribir(String contenido);
}
