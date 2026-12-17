import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:maestria_flutter/dominio.dart';
import 'package:maestria_flutter/entrega.dart';

class _RepositorioSinRespuesta implements RepositorioResumen {
  @override
  Future<Resultado<Resumen>> obtener() =>
      Completer<Resultado<Resumen>>().future;
}

void main() {
  testWidgets('cargando es observable mientras no hay respuesta', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      PantallaResumen(repositorio: _RepositorioSinRespuesta()),
    );
    await tester.pump();

    expect(find.text('Cargando...'), findsOneWidget);
    expect(find.text('Resumen: 3 gastos'), findsNothing);
    expect(find.text('Fallo de red'), findsNothing);
  });
}
