abstract interface class Entidad {
  String get id;
}

class Producto implements Entidad {
  @override
  final String id;
  final String nombre;

  const Producto(this.id, this.nombre);
}

class Repositorio<T extends Entidad> {
  final Map<String, T> _items = <String, T>{};

  void agregar(T item) => _items[item.id] = item;

  T? buscar(String id) => _items[id];

  List<R> mapear<R>(R Function(T item) transformar) =>
      _items.values.map(transformar).toList(growable: false);
}

sealed class Resultado<T> {
  const Resultado();
}

class Exito<T> extends Resultado<T> {
  final T valor;
  const Exito(this.valor);
}

class Fallo<T> extends Resultado<T> {
  final String mensaje;
  const Fallo(this.mensaje);
}

Map<K, List<T>> agruparPor<T, K>(Iterable<T> items, K Function(T item) clave) {
  final grupos = <K, List<T>>{};
  for (final item in items) {
    grupos.putIfAbsent(clave(item), () => <T>[]).add(item);
  }
  return grupos;
}

void main() {
  final repositorio = Repositorio<Producto>();
  repositorio.agregar(const Producto('p1', 'Teclado'));
  repositorio.agregar(const Producto('p2', 'Mouse'));

  print('buscar: ${repositorio.buscar('p1')?.nombre}');
  print('nombres: ${repositorio.mapear((producto) => producto.nombre.toUpperCase())}');

  final grupos = agruparPor(<int>[1, 2, 3, 4], (n) => n.isEven ? 'par' : 'impar');
  print('grupos: $grupos');

  const Resultado<int> resultado = Exito<int>(42);
  final texto = switch (resultado) {
    Exito<int>(:final valor) => 'Éxito: $valor',
    Fallo<int>(:final mensaje) => 'Fallo: $mensaje',
  };
  print(texto);

  final List<num> numeros = <int>[1, 2, 3];
  try {
    numeros.add(1.5);
  } on TypeError {
    print('Covarianza: mutar con un tipo incompatible falla en runtime');
  }
}
