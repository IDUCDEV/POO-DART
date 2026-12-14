import 'package:dart_poo_lab/practicas/solucion_23_arquitectura_puertos.dart';
import 'package:test/test.dart';

class RepositorioInventarioEspia implements RepositorioInventario {
  final Map<String, Producto> _datos = <String, Producto>{};
  final List<String> llamadas = <String>[];

  @override
  Producto? buscar(String sku) {
    llamadas.add('buscar:$sku');
    return _datos[sku];
  }

  @override
  void guardar(Producto producto) {
    llamadas.add('guardar:${producto.sku}');
    _datos[producto.sku] = producto;
  }

  @override
  List<Producto> todos() {
    llamadas.add('todos');
    return List<Producto>.unmodifiable(_datos.values);
  }
}

void main() {
  group('Reto 23 - Arquitectura por capas, puertos y adaptadores', () {
    late RepositorioInventarioEnMemoria repositorio;
    late ServicioInventario servicio;

    setUp(() {
      repositorio = RepositorioInventarioEnMemoria();
      servicio = ServicioInventario(repositorio);
    });

    test('registrar entrada crea el producto si no existe', () {
      final producto = servicio.registrarEntrada(
        sku: 'sku-1',
        nombre: 'Teclado',
        cantidad: 3,
      );

      expect(producto.stock, 3);
      expect(repositorio.buscar('sku-1')?.nombre, 'Teclado');
    });

    test('registrar entrada acumula stock', () {
      servicio.registrarEntrada(sku: 'sku-1', nombre: 'Teclado', cantidad: 3);
      final producto = servicio.registrarEntrada(
        sku: 'sku-1',
        nombre: 'Teclado',
        cantidad: 2,
      );

      expect(producto.stock, 5);
    });

    test('registrar salida reduce stock', () {
      servicio.registrarEntrada(sku: 'sku-1', nombre: 'Teclado', cantidad: 5);
      final producto = servicio.registrarSalida(sku: 'sku-1', cantidad: 2);

      expect(producto.stock, 3);
    });

    test('registrar salida sin stock suficiente lanza StateError', () {
      servicio.registrarEntrada(sku: 'sku-1', nombre: 'Teclado', cantidad: 1);

      expect(
        () => servicio.registrarSalida(sku: 'sku-1', cantidad: 2),
        throwsStateError,
      );
    });

    test('registrar salida de un producto inexistente lanza StateError', () {
      expect(
        () => servicio.registrarSalida(sku: 'no-existe', cantidad: 1),
        throwsStateError,
      );
    });

    test('rechaza cantidades no positivas', () {
      expect(
        () => servicio.registrarEntrada(
          sku: 'sku-1',
          nombre: 'Teclado',
          cantidad: 0,
        ),
        throwsArgumentError,
      );
      expect(
        () => servicio.registrarSalida(sku: 'sku-1', cantidad: -1),
        throwsArgumentError,
      );
    });

    test('conStockBajo filtra por umbral', () {
      servicio.registrarEntrada(sku: 'a', nombre: 'A', cantidad: 1);
      servicio.registrarEntrada(sku: 'b', nombre: 'B', cantidad: 10);

      expect(
        servicio.conStockBajo(2).map((producto) => producto.sku).toList(),
        <String>['a'],
      );
    });

    test('el caso de uso solo habla con el puerto', () {
      final espia = RepositorioInventarioEspia();
      final servicioConEspia = ServicioInventario(espia);

      servicioConEspia.registrarEntrada(
        sku: 'sku-1',
        nombre: 'Teclado',
        cantidad: 2,
      );

      expect(espia.llamadas, <String>['buscar:sku-1', 'guardar:sku-1']);
    });
  });
}
