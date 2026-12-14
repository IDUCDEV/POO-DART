import 'package:dart_poo_lab/practicas/solucion_23_arquitectura_puertos.dart';

void main() {
  final repositorio = RepositorioInventarioEnMemoria();
  final servicio = ServicioInventario(repositorio);

  servicio.registrarEntrada(sku: 'sku-1', nombre: 'Teclado', cantidad: 5);
  servicio.registrarEntrada(sku: 'sku-2', nombre: 'Ratón', cantidad: 2);
  servicio.registrarSalida(sku: 'sku-1', cantidad: 2);

  print('inventario: ${repositorio.todos()}');
  print('stock bajo (<= 3): ${servicio.conStockBajo(3).map((p) => p.sku)}');
  print(
      'búsquedas: ${repositorio.busquedas}, guardados: ${repositorio.guardados}');

  final otroRepo = RepositorioInventarioEnMemoria();
  final otroServicio = ServicioInventario(otroRepo);
  otroServicio.registrarEntrada(sku: 'sku-9', nombre: 'Monitor', cantidad: 1);
  print('otro adaptador: ${otroRepo.todos()}');
}
