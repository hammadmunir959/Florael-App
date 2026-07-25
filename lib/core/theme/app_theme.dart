import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_typography.dart';
import 'spacing.dart';

/// Florael ThemeData builders — light and dark.
/// Sourced from design.md §2–§6.
abstract final class AppTheme {
  static ThemeData light() => _build(
        brightness: Brightness.light,
        bg: AppColors.bgPrimaryLight,
        surface: AppColors.bgSurfaceLight,
        subtle: AppColors.bgSubtleLight,
        textPrimary: AppColors.textPrimaryLight,
        textSecondary: AppColors.textSecondaryLight,
        accent: AppColors.accentPrimaryLight,
        accentDeep: AppColors.accentDeepLight,
        accentSoft: AppColors.accentSoftLight,
        border: AppColors.borderSubtleLight,
        error: AppColors.signalErrorLight,
      );

  static ThemeData dark() => _build(
        brightness: Brightness.dark,
        bg: AppColors.bgPrimaryDark,
        surface: AppColors.bgSurfaceDark,
        subtle: AppColors.bgSubtleDark,
        textPrimary: AppColors.textPrimaryDark,
        textSecondary: AppColors.textSecondaryDark,
        accent: AppColors.accentPrimaryDark,
        accentDeep: AppColors.accentDeepDark,
        accentSoft: AppColors.accentSoftDark,
        border: AppColors.borderSubtleDark,
        error: AppColors.signalErrorDark,
      );

  static ThemeData _build({
    required Brightness brightness,
    required Color bg,
    required Color surface,
    required Color subtle,
    required Color textPrimary,
    required Color textSecondary,
    required Color accent,
    required Color accentDeep,
    required Color accentSoft,
    required Color border,
    required Color error,
  }) {
    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: accent,
      onPrimary: Colors.white,
      primaryContainer: accentSoft,
      onPrimaryContainer: accentDeep,
      secondary: accentSoft,
      onSecondary: accentDeep,
      secondaryContainer: accentSoft,
      onSecondaryContainer: accentDeep,
      surface: surface,
      onSurface: textPrimary,
      error: error,
      onError: Colors.white,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: bg,

      // Card theme — design §6.3
      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.card),
          side: BorderSide(color: border, width: 1),
        ),
        margin: EdgeInsets.zero,
      ),

      // ElevatedButton (primary) — design §6.1
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: accent,
          foregroundColor: Colors.white,
          disabledBackgroundColor: subtle,
          disabledForegroundColor: textSecondary,
          minimumSize: const Size(double.infinity, AppSpacing.minTapTarget),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.button),
          ),
          elevation: 0,
          textStyle: AppTypography.label(Colors.white),
        ),
      ),

      // InputDecoration — design §6.4
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.s16,
          vertical: AppSpacing.s12,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.input),
          borderSide: BorderSide(color: border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.input),
          borderSide: BorderSide(color: border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.input),
          borderSide: BorderSide(color: accent, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.input),
          borderSide: BorderSide(color: error, width: 1.5),
        ),
        hintStyle: AppTypography.body(textSecondary),
      ),

      // Chip (symptom selector) — design §6.2
      chipTheme: ChipThemeData(
        backgroundColor: subtle,
        labelStyle: AppTypography.label(textSecondary),
        selectedColor: accentSoft,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.chip),
          side: BorderSide(color: border),
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.s12,
          vertical: AppSpacing.s8,
        ),
      ),

      // BottomNavigationBar
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: surface,
        selectedItemColor: accent,
        unselectedItemColor: textSecondary,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
      ),

      // AppBar
      appBarTheme: AppBarTheme(
        backgroundColor: bg,
        foregroundColor: textPrimary,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: AppTypography.h1(textPrimary),
      ),

      // Divider
      dividerTheme: DividerThemeData(color: border, thickness: 1),

      // Text
      textTheme: TextTheme(
        displayLarge: AppTypography.display(textPrimary),
        titleLarge: AppTypography.h1(textPrimary),
        titleMedium: AppTypography.h2(textPrimary),
        bodyLarge: AppTypography.body(textPrimary),
        bodySmall: AppTypography.bodySmall(textSecondary),
        labelLarge: AppTypography.label(textPrimary),
        labelSmall: AppTypography.label(textSecondary),
      ),
    );
  }
}
