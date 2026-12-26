import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_palette.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get light {
    const scheme = ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.primary,
      onPrimary: Colors.white,
      secondary: AppColors.brand,
      onSecondary: Colors.white,
      error: AppColors.sosDark,
      onError: Colors.white,
      surface: Color(0xFFFFFFFF),
      onSurface: Color(0xFF171D1B),
      outline: Color(0xFFE3E7E8),
      outlineVariant: Color(0xFFEEF1F2),
      shadow: Color(0x160D2118),
      scrim: Colors.black54,
      inverseSurface: Color(0xFF242A2E),
      onInverseSurface: Colors.white,
      inversePrimary: AppColors.brandHighlight,
      tertiary: Color(0xFF3E8065),
      onTertiary: Colors.white,
      surfaceTint: AppColors.brand,
    );
    return _build(
      brightness: Brightness.light,
      scheme: scheme,
      palette: AppPalette.light,
      background: const Color(0xFFF5F6F7),
      surface: Colors.white,
      text: const Color(0xFF171D1B),
      secondaryText: const Color(0xFF68736F),
      border: const Color(0xFFE3E7E8),
      fieldFill: const Color(0xFFFFFFFF),
      button: AppColors.primary,
    );
  }

  static ThemeData get dark {
    const background = Color(0xFF101214);
    const surface = Color(0xFF1A1E21);
    const text = Color(0xFFF2F5F4);
    const secondaryText = Color(0xFFADB8B4);
    const border = Color(0xFF30383C);
    const scheme = ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xFF55D6A3),
      onPrimary: Color(0xFF062719),
      secondary: Color(0xFF55D6A3),
      onSecondary: Color(0xFF062719),
      error: Color(0xFFFF8A91),
      onError: Color(0xFF3B080B),
      surface: surface,
      onSurface: text,
      outline: border,
      outlineVariant: Color(0xFF242A2E),
      shadow: Colors.black,
      scrim: Colors.black87,
      inverseSurface: Color(0xFFF2F5F4),
      onInverseSurface: background,
      inversePrimary: AppColors.primary,
      tertiary: Color(0xFF8BD8B8),
      onTertiary: Color(0xFF09271A),
      surfaceTint: Color(0xFF55D6A3),
    );
    return _build(
      brightness: Brightness.dark,
      scheme: scheme,
      palette: AppPalette.dark,
      background: background,
      surface: surface,
      text: text,
      secondaryText: secondaryText,
      border: border,
      fieldFill: const Color(0xFF202529),
      button: const Color(0xFF137B56),
    );
  }

  static ThemeData _build({
    required Brightness brightness,
    required ColorScheme scheme,
    required AppPalette palette,
    required Color background,
    required Color surface,
    required Color text,
    required Color secondaryText,
    required Color border,
    required Color fieldFill,
    required Color button,
  }) {
    final dark = brightness == Brightness.dark;
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(18),
      side: BorderSide(color: border, width: 1),
    );
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      extensions: [palette],
      scaffoldBackgroundColor: background,
      textTheme: TextTheme(
        bodyLarge: TextStyle(color: text),
        bodyMedium: TextStyle(color: text),
        bodySmall: TextStyle(color: secondaryText),
        titleLarge: TextStyle(color: text, fontWeight: FontWeight.bold),
        titleMedium: TextStyle(color: text, fontWeight: FontWeight.w600),
        titleSmall: TextStyle(color: secondaryText),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        foregroundColor: text,
        elevation: 0,
        centerTitle: false,
        surfaceTintColor: Colors.transparent,
      ),
      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        shape: shape,
        margin: EdgeInsets.zero,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: fieldFill,
        contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 13),
        hintStyle: TextStyle(color: secondaryText),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: dark ? const Color(0xFF55D6A3) : AppColors.primary, width: 1.5),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: button,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 19, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: surface,
        selectedItemColor: dark ? const Color(0xFF55D6A3) : AppColors.primary,
        unselectedItemColor: secondaryText,
        type: BottomNavigationBarType.fixed,
        showUnselectedLabels: true,
        selectedLabelStyle: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
        unselectedLabelStyle: const TextStyle(fontSize: 10, fontWeight: FontWeight.w500),
        elevation: 0,
      ),
      dividerTheme: DividerThemeData(color: border, thickness: 1, space: 1),
    );
  }
}
