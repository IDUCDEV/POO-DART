import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('el paquete anidado ejecuta tests de widget', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const Directionality(
        textDirection: TextDirection.ltr,
        child: Center(child: Text('Humo')),
      ),
    );
    expect(find.text('Humo'), findsOneWidget);
  });
}
