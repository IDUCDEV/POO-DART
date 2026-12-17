import 'package:flutter_test/flutter_test.dart';
import 'package:maestria_flutter/dominio.dart';
import 'package:maestria_flutter/entrega.dart';

class _RepositorioConDatos implements RepositorioResumen {
  @override
  Future<Resultado<Resumen>> obtener() async => Exito<Resumen>(Resumen(3));
}

void main() {
  testWidgets('los datos sustituyen al indicador de carga', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      PantallaResumen(repositorio: _RepositorioConDatos()),
    );
    await tester.pumpAndSettle();

    expect(find.text('Resumen: 3 gastos'), findsOneWidget);
    expect(find.text('Cargando...'), findsNothing);
    expect(find.text('Fallo de red'), findsNothing);
  });
}
