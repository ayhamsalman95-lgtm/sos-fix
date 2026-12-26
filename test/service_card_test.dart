import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:test_app3/data/mock_services.dart';
import 'package:test_app3/models/service_model.dart';
import 'package:test_app3/theme/app_theme.dart';
import 'package:test_app3/widgets/service_card.dart';

ServiceModel _service(String id) => mockServices.firstWhere((s) => s.id == id);

/// Pumps a card in a bounded cell, like a grid tile, under [theme].
Future<void> _pumpCard(
  WidgetTester tester, {
  required ServiceModel service,
  required VoidCallback onTap,
  String? photoAssetPath,
  ThemeData? theme,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      theme: theme ?? AppTheme.light,
      home: Scaffold(
        body: Center(
          child: SizedBox(
            width: 160,
            height: 230,
            child: ServiceCard(
              service: service,
              onTap: onTap,
              photoAssetPath: photoAssetPath,
            ),
          ),
        ),
      ),
    ),
  );
}

void main() {
  final electricity = _service('electricity');

  testWidgets('shows the icon design when no photo is registered', (
    tester,
  ) async {
    await _pumpCard(tester, service: electricity, onTap: () {});
    await tester.pumpAndSettle();

    expect(find.byType(Image), findsNothing);
    expect(find.byIcon(electricity.icon), findsOneWidget);
    expect(find.text('كهرباء'), findsOneWidget);
  });

  testWidgets('falls back to the icon when a registered photo fails to load', (
    tester,
  ) async {
    await _pumpCard(
      tester,
      service: electricity,
      onTap: () {},
      photoAssetPath: 'assets/images/services/does_not_exist.jpg',
    );
    await tester.pumpAndSettle();

    // The failed image is replaced by the icon fallback, with no crash.
    expect(find.byType(Image), findsNothing);
    expect(find.byIcon(electricity.icon), findsOneWidget);
    expect(find.text('كهرباء'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('fallback works in the dark theme', (tester) async {
    await _pumpCard(
      tester,
      service: electricity,
      onTap: () {},
      photoAssetPath: 'assets/images/services/does_not_exist.jpg',
      theme: AppTheme.dark,
    );
    await tester.pumpAndSettle();

    expect(find.byIcon(electricity.icon), findsOneWidget);
    expect(find.text('كهرباء'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('icon design renders in the dark theme', (tester) async {
    await _pumpCard(
      tester,
      service: electricity,
      onTap: () {},
      theme: AppTheme.dark,
    );
    await tester.pumpAndSettle();

    expect(find.byIcon(electricity.icon), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('tapping the card calls onTap', (tester) async {
    var taps = 0;
    await _pumpCard(tester, service: electricity, onTap: () => taps++);
    await tester.pumpAndSettle();

    await tester.tap(find.byType(ServiceCard));
    expect(taps, 1);
  });

  testWidgets('keeps the service ID and name unchanged', (tester) async {
    final card = ServiceCard(service: electricity, onTap: () {});
    expect(card.service.id, 'electricity');
    expect(card.service.nameAr, 'كهرباء');
  });
}
