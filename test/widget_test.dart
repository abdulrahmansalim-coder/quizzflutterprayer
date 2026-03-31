import 'package:flutter_test/flutter_test.dart';
import 'package:digital_atelier/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const DigitalAtelierApp());
    expect(find.byType(DigitalAtelierApp), findsOneWidget);
  });
}