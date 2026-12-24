import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:test_app3/main.dart';
import 'package:test_app3/services/theme_controller.dart';

ThemeMode? appThemeMode(WidgetTester tester) {
  return tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode;
}

void main() {
  testWidgets('light is the default theme', (tester) async {
    expect(ThemeController.mode.value, ThemeMode.light);
  });

  testWidgets('selecting a theme updates MaterialApp immediately', (
    tester,
  ) async {
    await tester.pumpWidget(const SosFixApp());
    expect(appThemeMode(tester), ThemeMode.light);

    ThemeController.setMode(ThemeMode.dark);
    await tester.pump();
    expect(appThemeMode(tester), ThemeMode.dark);

    ThemeController.setMode(ThemeMode.system);
    await tester.pump();
    expect(appThemeMode(tester), ThemeMode.system);

    // Restore the default and let the splash timer finish so no timer leaks.
    ThemeController.setMode(ThemeMode.light);
    await tester.pump(const Duration(seconds: 3));
    expect(appThemeMode(tester), ThemeMode.light);
  });
}
