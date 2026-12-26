import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Theme-aware neutral colors.
///
/// Light values match [AppColors] exactly, so light mode is unchanged.
/// Dark values are used when the dark theme is active.
/// Brand fills and emergency graphical accents remain fixed. Semantic
/// foregrounds for emergency and success text adapt to the active theme.
@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  final Color background;
  final Color surface;
  final Color border;
  final Color textPrimary;
  final Color textSecondary;

  /// Brand blue when used as a foreground (icons, text, borders).
  /// The deep brand blue is too dark to read on dark surfaces.
  final Color brandForeground;
  final Color sosText;
  final Color successText;

  const AppPalette({
    required this.background,
    required this.surface,
    required this.border,
    required this.textPrimary,
    required this.textSecondary,
    required this.brandForeground,
    required this.sosText,
    required this.successText,
  });

  static const AppPalette light = AppPalette(
    background: AppColors.background,
    surface: AppColors.surface,
    border: AppColors.border,
    textPrimary: AppColors.textPrimary,
    textSecondary: AppColors.textSecondary,
    brandForeground: AppColors.primary,
    sosText: AppColors.sosDark,
    successText: Color(0xFF176B2D),
  );

  static const AppPalette dark = AppPalette(
    background: Color(0xFF121212),
    surface: Color(0xFF1E1E1E),
    border: Color(0xFF333333),
    textPrimary: Color(0xFFFFFFFF),
    textSecondary: Color(0xFFBDBDBD),
    brandForeground: Color(0xFF8FB3F0),
    sosText: Color(0xFFFF8A91),
    successText: Color(0xFF73D58A),
  );

  @override
  AppPalette copyWith({
    Color? background,
    Color? surface,
    Color? border,
    Color? textPrimary,
    Color? textSecondary,
    Color? brandForeground,
    Color? sosText,
    Color? successText,
  }) {
    return AppPalette(
      background: background ?? this.background,
      surface: surface ?? this.surface,
      border: border ?? this.border,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      brandForeground: brandForeground ?? this.brandForeground,
      sosText: sosText ?? this.sosText,
      successText: successText ?? this.successText,
    );
  }

  @override
  AppPalette lerp(ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) return this;
    return AppPalette(
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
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
  /// The palette for the active theme. Falls back to light when the theme
  /// does not carry the extension (for example, a bare MaterialApp in tests).
  AppPalette get palette =>
      Theme.of(this).extension<AppPalette>() ?? AppPalette.light;
}
