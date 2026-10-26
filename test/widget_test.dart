import 'package:flutter_test/flutter_test.dart';
import 'package:test_app3/main.dart';

void main() {
  testWidgets('SOS FIX app launches', (WidgetTester tester) async {
    await tester.pumpWidget(const SosFixApp());
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });
}
