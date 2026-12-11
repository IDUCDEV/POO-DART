import 'package:dart_poo_lab/practicas/solucion_20_testing.dart';

class RepositorioEnMemoria implements RepositorioProductos {
  final Map<String, Producto> _productos;

  RepositorioEnMemoria(this._productos);

  @override
  Producto? buscarPorId(String id) => _productos[id];
}

void main() {
  final repositorio = RepositorioEnMemoria(<String, Producto>{
    'p1': const Producto(id: 'p1', nombre: 'Teclado', precioCentavos: 1000),
    'p2': const Producto(id: 'p2', nombre: 'Mouse', precioCentavos: 500),
  });
  final carrito = ServicioCarrito(repositorio);

  carrito.agregar('p1', cantidad: 2);
  carrito.agregar('p2');
  print('unidades: ${carrito.unidades}');
  print('total: ${carrito.totalCentavos()} centavos');

  try {
    carrito.agregar('no-existe');
  } on ProductoNoEncontradoException catch (error) {
    print('Error esperado: $error');
  }

  carrito.vaciar();
  try {
    carrito.totalCentavos();
  } on CarritoVacioException catch (error) {
    print('Error esperado: $error');
  }
}
