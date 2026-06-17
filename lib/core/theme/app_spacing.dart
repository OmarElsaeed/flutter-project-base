/// The ONLY place spacing, sizing, and radius magic numbers are allowed
/// (hard rule 4). Use these constants instead of bare numbers in widgets.
abstract final class AppSpacing {
  const AppSpacing._();

  // Spacing scale (8pt-ish).
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 48;

  // Corner radii.
  static const double radiusSm = 8;
  static const double radiusMd = 12;
  static const double radiusLg = 16;

  // Component sizing.
  static const double buttonHeight = 52;
  static const double inputHeight = 56;
  static const double iconMd = 24;

  // Stroke / border widths.
  static const double stroke = 2;
}
