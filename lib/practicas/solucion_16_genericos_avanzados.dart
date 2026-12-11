abstract interface class Entidad {
  String get id;
}

class Producto implements Entidad {
  @override
  final String id;
  final String nombre;
  final double precio;

  const Producto({
    required this.id,
    required this.nombre,
    required this.precio,
  });
}

class Repositorio<T extends Entidad> {
  final Map<String, T> _items = <String, T>{};

  void agregar(T item) {
    if (_items.containsKey(item.id)) {
      throw ArgumentError('Ya existe una entidad con id "${item.id}"');
    }
    _items[item.id] = item;
  }

  T? buscar(String id) => _items[id];

  T? eliminar(String id) => _items.remove(id);

  int get cantidad => _items.length;

  List<T> get todos => List<T>.unmodifiable(_items.values);

  List<T> filtrar(bool Function(T item) condicion) =>
      _items.values.where(condicion).toList(growable: false);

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

R foldResultado<T, R>(
  Resultado<T> resultado, {
  required R Function(T valor) exito,
  required R Function(String mensaje) fallo,
}) =>
    switch (resultado) {
      Exito<T>(:final valor) => exito(valor),
      Fallo<T>(:final mensaje) => fallo(mensaje),
    };

Map<K, List<T>> agruparPor<T, K>(Iterable<T> items, K Function(T item) clave) {
  final grupos = <K, List<T>>{};
  for (final item in items) {
    grupos.putIfAbsent(clave(item), () => <T>[]).add(item);
  }
  return grupos;
}

bool laCovarianzaFallaAlMutear() {
  final List<num> numeros = <int>[1, 2, 3];
  try {
    numeros.add(1.5);
    return false;
  } on TypeError {
    return true;
  }
}
