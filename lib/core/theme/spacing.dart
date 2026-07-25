/// Florael spacing constants — sourced from design.md §4.
/// Base unit: 4px. Standard scale: 4, 8, 12, 16, 24, 32, 48.
abstract final class AppSpacing {
  static const double s4 = 4;
  static const double s8 = 8;
  static const double s12 = 12;
  static const double s16 = 16;
  static const double s20 = 20;
  static const double s24 = 24;
  static const double s32 = 32;
  static const double s48 = 48;

  /// Horizontal screen padding — 20px both sides
  static const double screenPadding = 20;

  /// Card internal padding — 16px
  static const double cardPadding = 16;

  /// Vertical gap between stacked cards — 12px
  static const double cardGap = 12;

  /// Minimum tap target — 48×48px (TR-A accessibility)
  static const double minTapTarget = 48;
}

/// Florael corner radius constants — sourced from design.md §5.
abstract final class AppRadius {
  /// Cards — 16px
  static const double card = 16;

  /// Buttons (primary/secondary) — 12px
  static const double button = 12;

  /// Chips — 20px (pill shape)
  static const double chip = 20;

  /// Bottom sheets / modals — 24px (top corners only)
  static const double bottomSheet = 24;

  /// Input fields — 12px
  static const double input = 12;
}
