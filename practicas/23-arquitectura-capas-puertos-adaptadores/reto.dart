import 'package:dart_poo_lab/practicas/solucion_23_arquitectura_puertos.dart'
    as base;

/// Reto 23 - Arquitectura por capas, puertos y adaptadores
///
/// Completa los TODO. Al terminar, ejecuta:
/// `dart run practicas/23-arquitectura-capas-puertos-adaptadores/verificar_reto.dart`
class ServicioInventario {
  ServicioInventario(base.RepositorioInventario repositorio) {
    throw UnimplementedError('Guarda el puerto en un campo privado');
  }

  base.Producto registrarEntrada({
    required String sku,
    required String nombre,
    required int cantidad,
  }) {
    throw UnimplementedError('Crea o acumula stock y guarda');
  }

  base.Producto registrarSalida({required String sku, required int cantidad}) {
    throw UnimplementedError('Valida stock, descuenta y guarda');
  }

  List<base.Producto> conStockBajo(int umbral) {
    throw UnimplementedError('Filtra el inventario por umbral');
  }
}
