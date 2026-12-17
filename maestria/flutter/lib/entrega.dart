import 'package:flutter/widgets.dart';

import 'dominio.dart';
import 'estado_pantalla.dart';

/// Punto editable del ejercicio: recibe el repositorio por inyección.
class PantallaResumen extends StatefulWidget {
  const PantallaResumen({super.key, required this.repositorio});

  final RepositorioResumen repositorio;

  @override
  State<PantallaResumen> createState() => _PantallaResumenState();
}

class _PantallaResumenState extends State<PantallaResumen> {
  EstadoPantalla _estado = const Cargando();

  @override
  void initState() {
    super.initState();
    _cargar();
  }

  Future<void> _cargar() async {
    await widget.repositorio.obtener();
    // Pendiente: convertir el resultado en un estado con decisión exhaustiva.
  }

  @override
  Widget build(BuildContext context) {
    // Pendiente: mostrar un resultado distinto para cada estado.
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Center(child: Text(_estado.etiqueta)),
    );
  }
}
