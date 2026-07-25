import 'package:flutter/material.dart';

/// Florael color tokens — sourced from design.md §2
/// All colors have both light and dark variants.
abstract final class AppColors {
  // ── Light Mode ──────────────────────────────────────────────────────────
  static const Color bgPrimaryLight = Color(0xFFFBF6F3);
  static const Color bgSurfaceLight = Color(0xFFFFFFFF);
  static const Color bgSubtleLight = Color(0xFFF4ECE9);

  static const Color textPrimaryLight = Color(0xFF2E2430);
  static const Color textSecondaryLight = Color(0xFF6E6470);

  static const Color accentPrimaryLight = Color(0xFF8E5B6B);
  static const Color accentDeepLight = Color(0xFF5B3A4A);
  static const Color accentSoftLight = Color(0xFFE7C9CE);

  static const Color signalPeriodLight = Color(0xFFB23A48);
  static const Color signalFertileLight = Color(0xFF5C8C6B);
  static const Color signalOvulationLight = Color(0xFFC98A2E);
  static const Color signalTodayLight = Color(0xFF8E5B6B);
  static const Color signalErrorLight = Color(0xFFC0392B);

  static const Color borderSubtleLight = Color(0xFFE7DEDA);

  // ── Dark Mode ───────────────────────────────────────────────────────────
  static const Color bgPrimaryDark = Color(0xFF1E1820);
  static const Color bgSurfaceDark = Color(0xFF2A222C);
  static const Color bgSubtleDark = Color(0xFF332A36);

  static const Color textPrimaryDark = Color(0xFFF3ECEE);
  static const Color textSecondaryDark = Color(0xFFB6A9B4);

  static const Color accentPrimaryDark = Color(0xFFD9A0AE);
  static const Color accentDeepDark = Color(0xFFF0C3CE);
  static const Color accentSoftDark = Color(0xFF4A3640);

  static const Color signalPeriodDark = Color(0xFFE06A76);
  static const Color signalFertileDark = Color(0xFF7FAF8C);
  static const Color signalOvulationDark = Color(0xFFE0AC5C);
  static const Color signalTodayDark = Color(0xFFD9A0AE);
  static const Color signalErrorDark = Color(0xFFE06A76);

  static const Color borderSubtleDark = Color(0xFF3D3440);
}

/// Dashboard phase gradient colors (from dashboard-design.md)
abstract final class PhaseColors {
  // Menstruation
  static const Color menstruatingLightTop = Color(0xFFFF6B8A);
  static const Color menstruatingLightBottom = Color(0xFFC94B6B);
  static const Color menstruatingDarkTop = Color(0xFF6B1A2E);
  static const Color menstruatingDarkBottom = Color(0xFF3D0D1A);
  
  // Follicular
  static const Color follicularLightTop = Color(0xFF7EC8E3);
  static const Color follicularLightBottom = Color(0xFF4A9DB5);
  static const Color follicularDarkTop = Color(0xFF0D3A47);
  static const Color follicularDarkBottom = Color(0xFF061E26);

  // Ovulation
  static const Color ovulationLightTop = Color(0xFF56CFB2);
  static const Color ovulationLightBottom = Color(0xFF2DA882);
  static const Color ovulationDarkTop = Color(0xFF0D3D2F);
  static const Color ovulationDarkBottom = Color(0xFF061E17);

  // Luteal
  static const Color lutealLightTop = Color(0xFFB08ED8);
  static const Color lutealLightBottom = Color(0xFF7B5EA7);
  static const Color lutealDarkTop = Color(0xFF2E1A4A);
  static const Color lutealDarkBottom = Color(0xFF180D28);

  // Unknown
  static const Color unknownLightTop = Color(0xFFF0E6FF);
  static const Color unknownLightBottom = Color(0xFFD9C8F5);
  static const Color unknownDarkTop = Color(0xFF1C1030);
  static const Color unknownDarkBottom = Color(0xFF0E0820);
}
