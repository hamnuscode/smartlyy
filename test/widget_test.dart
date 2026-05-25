import 'package:flutter_test/flutter_test.dart';
import 'package:smartlyy/app.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const SmartlyyApp());
    expect(find.byType(SmartlyyApp), findsOneWidget);
  });
}
