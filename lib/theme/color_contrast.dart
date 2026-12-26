import 'package:flutter/material.dart';

/// WCAG 2.x contrast calculations for opaque foreground/background colors.
class ColorContrast {
  ColorContrast._();

  static double ratio(Color foreground, Color background) {
    final first = foreground.computeLuminance();
    final second = background.computeLuminance();
    final lighter = first > second ? first : second;
    final darker = first > second ? second : first;
    return (lighter + 0.05) / (darker + 0.05);
  }
}
