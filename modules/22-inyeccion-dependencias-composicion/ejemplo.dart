class Usuario {
  final String id;
  final String nombre;

  const Usuario({required this.id, required this.nombre});
}

abstract interface class Reloj {
  DateTime ahora();
}

class RelojSistema implements Reloj {
  const RelojSistema();

  @override
  DateTime ahora() => DateTime.now();
}

class RelojFijo implements Reloj {
  final DateTime momento;

  const RelojFijo(this.momento);

  @override
  DateTime ahora() => momento;
}

abstract interface class RepositorioUsuarios {
  Usuario? buscarPorId(String id);
}

class RepositorioUsuariosEnMemoria implements RepositorioUsuarios {
  final Map<String, Usuario> _datos;

  RepositorioUsuariosEnMemoria(Iterable<Usuario> usuarios)
      : _datos = <String, Usuario>{
          for (final usuario in usuarios) usuario.id: usuario
        };

  @override
  Usuario? buscarPorId(String id) => _datos[id];
}

abstract interface class Notificador {
  void enviar(String mensaje);
}

class NotificadorConsola implements Notificador {
  const NotificadorConsola();

  @override
  void enviar(String mensaje) => print('[consola] $mensaje');
}

class NotificadorCaptura implements Notificador {
  final List<String> mensajes = <String>[];

  @override
  void enviar(String mensaje) => mensajes.add(mensaje);
}

class ServicioBienvenida {
  final Reloj _reloj;
  final RepositorioUsuarios _usuarios;
  final Notificador _notificador;

  const ServicioBienvenida(this._reloj, this._usuarios, this._notificador);

  String saludar(String usuarioId) {
    final usuario = _usuarios.buscarPorId(usuarioId);
    if (usuario == null) {
      throw ArgumentError.value(usuarioId, 'usuarioId', 'no existe');
    }
    final saludo =
        'Hola ${usuario.nombre}, son las ${_reloj.ahora().toIso8601String()}';
    _notificador.enviar(saludo);
    return saludo;
  }
}

void main() {
  final usuarios = RepositorioUsuariosEnMemoria(<Usuario>[
    const Usuario(id: 'u1', nombre: 'Ada'),
  ]);
  final reloj = RelojFijo(DateTime.utc(2026, 1, 15, 9));

  final captura = NotificadorCaptura();
  final servicioConCaptura = ServicioBienvenida(reloj, usuarios, captura);
  print(servicioConCaptura.saludar('u1'));
  print('mensajes capturados: ${captura.mensajes.length}');

  final servicioConConsola = ServicioBienvenida(
    reloj,
    usuarios,
    const NotificadorConsola(),
  );
  servicioConConsola.saludar('u1');
  print('el servicio no cambió: solo cambió el cableado');
}
