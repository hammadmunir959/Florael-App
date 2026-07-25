import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Florael typography scale — sourced from design.md §3.
/// Poppins for display/headings, Nunito for body text.
abstract final class AppTypography {
  static const double _lineHeightMultiplier = 1.4;

  /// Display — Poppins SemiBold 28sp
  /// Used for: cycle-wheel center number, onboarding headlines
  static TextStyle display(Color color) => GoogleFonts.poppins(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        color: color,
        height: _lineHeightMultiplier,
      );

  /// H1 — Poppins SemiBold 22sp
  /// Used for: screen titles
  static TextStyle h1(Color color) => GoogleFonts.poppins(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: color,
        height: _lineHeightMultiplier,
      );

  /// H2 — Poppins Medium 18sp
  /// Used for: section headers, card titles
  static TextStyle h2(Color color) => GoogleFonts.poppins(
        fontSize: 18,
        fontWeight: FontWeight.w500,
        color: color,
        height: _lineHeightMultiplier,
      );

  /// Body — Nunito Regular 15sp
  /// Used for: paragraphs, list items
  static TextStyle body(Color color) => GoogleFonts.nunito(
        fontSize: 15,
        fontWeight: FontWeight.w400,
        color: color,
        height: _lineHeightMultiplier,
      );

  /// Body Small — Nunito Regular 13sp
  /// Used for: captions, timestamps, helper text
  static TextStyle bodySmall(Color color) => GoogleFonts.nunito(
        fontSize: 13,
        fontWeight: FontWeight.w400,
        color: color,
        height: _lineHeightMultiplier,
      );

  /// Label — Nunito SemiBold 13sp
  /// Used for: chip text, button text
  static TextStyle label(Color color) => GoogleFonts.nunito(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: color,
        height: _lineHeightMultiplier,
      );
}
