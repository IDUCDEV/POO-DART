class Tarea {
  final String id;
  final String titulo;
  final bool completada;

  const Tarea({
    required this.id,
    required this.titulo,
    this.completada = false,
  });

  Tarea completar() => Tarea(id: id, titulo: titulo, completada: true);
}

abstract interface class RepositorioTareas {
  List<Tarea> listar();

  Tarea? buscar(String id);

  void guardar(Tarea tarea);
}

class RepositorioTareasEnMemoria implements RepositorioTareas {
  final Map<String, Tarea> _datos = <String, Tarea>{};

  @override
  List<Tarea> listar() => List<Tarea>.unmodifiable(_datos.values);

  @override
  Tarea? buscar(String id) => _datos[id];

  @override
  void guardar(Tarea tarea) => _datos[tarea.id] = tarea;
}

class RepositorioTareasConLog implements RepositorioTareas {
  final RepositorioTareas _interno;

  const RepositorioTareasConLog(this._interno);

  @override
  List<Tarea> listar() => _interno.listar();

  @override
  Tarea? buscar(String id) => _interno.buscar(id);

  @override
  void guardar(Tarea tarea) {
    print('[adaptador] guardando ${tarea.id}');
    _interno.guardar(tarea);
  }
}

class ServicioTareas {
  final RepositorioTareas _repositorio;

  const ServicioTareas(this._repositorio);

  void agregar({required String id, required String titulo}) {
    if (titulo.trim().isEmpty) {
      throw ArgumentError.value(titulo, 'titulo', 'no puede estar vacío');
    }
    _repositorio.guardar(Tarea(id: id, titulo: titulo));
  }

  bool completar(String id) {
    final tarea = _repositorio.buscar(id);
    if (tarea == null) {
      return false;
    }
    _repositorio.guardar(tarea.completar());
    return true;
  }

  List<Tarea> pendientes() => _repositorio
      .listar()
      .where((tarea) => !tarea.completada)
      .toList(growable: false);
}

void main() {
  final memoria = RepositorioTareasEnMemoria();
  final conLog = RepositorioTareasConLog(memoria);
  final servicio = ServicioTareas(conLog);

  servicio.agregar(id: 't1', titulo: 'Estudiar puertos');
  servicio.agregar(id: 't2', titulo: 'Escribir un adaptador');

  print('completada: ${servicio.completar('t1')}');
  print('pendientes: ${servicio.pendientes().map((t) => t.titulo).toList()}');

  final otroServicio = ServicioTareas(RepositorioTareasEnMemoria());
  otroServicio.agregar(id: 't9', titulo: 'Adaptador en memoria');
  print('otro cableado: ${otroServicio.pendientes().length} pendiente(s)');
}
