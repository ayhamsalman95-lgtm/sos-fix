import 'package:flutter/material.dart';

import 'app_colors.dart';

@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  final Color background;
  final Color surface;
  final Color surfaceVariant;
  final Color border;
  final Color textPrimary;
  final Color textSecondary;
  final Color brandForeground;
  final Color sosText;
  final Color successText;

  const AppPalette({
    required this.background,
    required this.surface,
    required this.surfaceVariant,
    required this.border,
    required this.textPrimary,
    required this.textSecondary,
    required this.brandForeground,
    required this.sosText,
    required this.successText,
  });

  static const AppPalette light = AppPalette(
    background: Color(0xFFF5F6F7),
    surface: Color(0xFFFFFFFF),
    surfaceVariant: Color(0xFFEEF1F2),
    border: Color(0xFFE3E7E8),
    textPrimary: Color(0xFF171D1B),
    textSecondary: Color(0xFF68736F),
    brandForeground: Color(0xFF0E7A52),
    sosText: AppColors.sosDark,
    successText: Color(0xFF176B2D),
  );

  static const AppPalette dark = AppPalette(
    background: Color(0xFF101214),
    surface: Color(0xFF1A1E21),
    surfaceVariant: Color(0xFF242A2E),
    border: Color(0xFF30383C),
    textPrimary: Color(0xFFF2F5F4),
    textSecondary: Color(0xFFADB8B4),
    brandForeground: Color(0xFF55D6A3),
    sosText: Color(0xFFFF8A91),
    successText: Color(0xFF73D58A),
  );

  @override
  AppPalette copyWith({
    Color? background,
    Color? surface,
    Color? surfaceVariant,
    Color? border,
    Color? textPrimary,
    Color? textSecondary,
    Color? brandForeground,
    Color? sosText,
    Color? successText,
  }) => AppPalette(
    background: background ?? this.background,
    surface: surface ?? this.surface,
    surfaceVariant: surfaceVariant ?? this.surfaceVariant,
    border: border ?? this.border,
    textPrimary: textPrimary ?? this.textPrimary,
    textSecondary: textSecondary ?? this.textSecondary,
    brandForeground: brandForeground ?? this.brandForeground,
    sosText: sosText ?? this.sosText,
    successText: successText ?? this.successText,
  );

  @override
  AppPalette lerp(ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) return this;
    return AppPalette(
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceVariant: Color.lerp(surfaceVariant, other.surfaceVariant, t)!,
      border: Color.lerp(border, other.border, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      brandForeground: Color.lerp(brandForeground, other.brandForeground, t)!,
      sosText: Color.lerp(sosText, other.sosText, t)!,
      successText: Color.lerp(successText, other.successText, t)!,
    );
  }
}

extension AppPaletteContext on BuildContext {
  AppPalette get palette =>
      Theme.of(this).extension<AppPalette>() ?? AppPalette.light;
}
