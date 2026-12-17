import 'package:flutter/widgets.dart';

import 'dominio.dart';
import 'estado_pantalla.dart';

/// Implementación de referencia: no se importa desde el paquete de entrega.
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
    final Resultado<Resumen> resultado = await widget.repositorio.obtener();
    if (!mounted) {
      return;
    }
    setState(() {
      _estado = switch (resultado) {
        Exito(:final valor) => ConDatos(valor),
        Fallo(:final mensaje) => ConError(mensaje),
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Center(
        child: switch (_estado) {
          Cargando() => const Text(_etiquetaCargando),
          ConDatos(:final resumen) => Text('Resumen: ${resumen.total} gastos'),
          ConError(:final mensaje) => Text(mensaje),
        },
      ),
    );
  }
}

const String _etiquetaCargando = 'Cargando...';
