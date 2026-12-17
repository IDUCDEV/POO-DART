import 'package:flutter_test/flutter_test.dart';
import 'package:maestria_flutter/dominio.dart';
import 'package:maestria_flutter/entrega.dart';

class _RepositorioConFallo implements RepositorioResumen {
  @override
  Future<Resultado<Resumen>> obtener() async => Fallo<Resumen>('Fallo de red');
}

void main() {
  testWidgets('el fallo del dominio llega a la pantalla como estado', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      PantallaResumen(repositorio: _RepositorioConFallo()),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('Fallo de red'), findsOneWidget);
    expect(find.text('Resumen: 3 gastos'), findsNothing);
    expect(find.text('Cargando...'), findsNothing);
  });
}
