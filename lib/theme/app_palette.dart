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
    background: Color(0xFFF6FBF8),
    surface: Color(0xFFFFFFFF),
    surfaceVariant: Color(0xFFEEF7F2),
    border: Color(0xFFD9ECE2),
    textPrimary: Color(0xFF14231C),
    textSecondary: Color(0xFF5B6E64),
    brandForeground: Color(0xFF0E7A52),
    sosText: AppColors.sosDark,
    successText: Color(0xFF176B2D),
  );

  static const AppPalette dark = AppPalette(
    background: Color(0xFF0B1A14),
    surface: Color(0xFF12251D),
    surfaceVariant: Color(0xFF183126),
    border: Color(0xFF24402F),
    textPrimary: Color(0xFFEAF5EF),
    textSecondary: Color(0xFF9FB7A9),
    brandForeground: Color(0xFF4CC99A),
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
