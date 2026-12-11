import 'package:dart_poo_lab/practicas/solucion_16_genericos_avanzados.dart';

void main() {
  final repositorio = Repositorio<Producto>();
  repositorio.agregar(const Producto(id: 'p1', nombre: 'Teclado', precio: 49.9));
  repositorio.agregar(const Producto(id: 'p2', nombre: 'Mouse', precio: 19.9));

  print('cantidad: ${repositorio.cantidad}');
  print('buscar p1: ${repositorio.buscar('p1')?.nombre}');
  print('baratos: ${repositorio.filtrar((p) => p.precio < 30).map((p) => p.nombre)}');
  print('nombres: ${repositorio.mapear((p) => p.nombre)}');

  const Resultado<int> ok = Exito<int>(7);
  const Resultado<int> error = Fallo<int>('sin stock');
  print(foldResultado<int, String>(ok, exito: (v) => 'OK $v', fallo: (m) => 'Error $m'));
  print(foldResultado<int, String>(error, exito: (v) => 'OK $v', fallo: (m) => 'Error $m'));

  print(agruparPor(<int>[1, 2, 3, 4], (n) => n.isEven ? 'par' : 'impar'));
}
