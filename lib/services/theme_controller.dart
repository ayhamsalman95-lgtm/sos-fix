import 'package:flutter/material.dart';

class ThemeController {
  ThemeController._();

  /// Light is the default for the demo. Persistence is intentionally absent:
  /// the choice resets on every launch.
  static final ValueNotifier<ThemeMode> mode = ValueNotifier<ThemeMode>(
    ThemeMode.light,
  );

  static void setMode(ThemeMode newMode) {
    mode.value = newMode;
  }
}
