import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const maroon = Color(0xFF6D1B2B);
  static const gold = Color(0xFFC8A24A);
  static const ivory = Color(0xFFFAF6F0);
  static const white = Color(0xFFFFFFFF);
  static const charcoal = Color(0xFF181415);
  static const charcoalSurface = Color(0xFF242021);
}

class AppTheme {
  static ThemeData get light => _build(
    ColorScheme.light(
      primary: AppColors.maroon,
      onPrimary: Colors.white,
      secondary: AppColors.gold,
      onSecondary: Colors.black,
      surface: AppColors.white,
      onSurface: const Color(0xFF2A1A1D),
      surfaceContainerHighest: const Color(0xFFF1E9DC),
      outlineVariant: AppColors.gold.withValues(alpha: .35),
    ),
    AppColors.ivory,
  );

  static ThemeData get dark => _build(
    ColorScheme.dark(
      primary: AppColors.gold,
      onPrimary: Colors.black,
      secondary: AppColors.gold,
      onSecondary: Colors.black,
      surface: AppColors.charcoalSurface,
      onSurface: const Color(0xFFF2EBDD),
      surfaceContainerHighest: const Color(0xFF332D2E),
      outlineVariant: AppColors.gold.withValues(alpha: .3),
    ),
    AppColors.charcoal,
  );

  static ThemeData _build(ColorScheme cs, Color bg) {
    final base = ThemeData(brightness: cs.brightness);
    final text = GoogleFonts.kantumruyProTextTheme(base.textTheme)
        .apply(bodyColor: cs.onSurface, displayColor: cs.onSurface);
    return ThemeData(
      useMaterial3: true,
      colorScheme: cs,
      scaffoldBackgroundColor: bg,
      textTheme: text,
      appBarTheme: AppBarTheme(
        backgroundColor: bg,
        surfaceTintColor: Colors.transparent,
        foregroundColor: cs.onSurface,
        centerTitle: false,
        titleTextStyle: text.titleLarge?.copyWith(fontWeight: FontWeight.w700),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        color: cs.surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(color: cs.outlineVariant),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: cs.surface,
        surfaceTintColor: Colors.transparent,
        indicatorColor: AppColors.gold.withValues(alpha: .3),
      ),
      chipTheme: ChipThemeData(
        selectedColor: cs.primary,
        checkmarkColor: cs.onPrimary,
        side: BorderSide(color: cs.outlineVariant),
        labelStyle: text.labelLarge,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(0, 50),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: cs.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: cs.outlineVariant),
        ),
      ),
    );
  }
}
