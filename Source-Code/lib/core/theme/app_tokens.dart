import 'package:material_ui/material_ui.dart';

/// Design tokens for Morning Momentum's calm, soft-blue, white & light-grey UI.
abstract final class AppTokens {
  // Brand & surface palette (soft blue, white, light grey).
  static const Color primaryBlue = Color(0xFF3B82F6);
  static const Color softBlue = Color(0xFF60A5FA);
  static const Color iceBlue = Color(0xFFEFF6FF);
  static const Color paleBlueBorder = Color(0xFFDBEAFE);

  static const Color lightCanvas = Color(0xFFF5F7FA);
  static const Color pureWhite = Color(0xFFFFFFFF);
  static const Color lightBorder = Color(0xFFE5EAF0);

  static const Color darkCanvas = Color(0xFF0F172A);
  static const Color darkSurface = Color(0xFF1E293B);
  static const Color darkBorder = Color(0xFF334155);

  static const Color textPrimaryLight = Color(0xFF0F172A);
  static const Color textSecondaryLight = Color(0xFF64748B);

  // Semantic accents.
  static const Color onTimeGreen = Color(0xFF10B981);
  static const Color warningAmber = Color(0xFFF59E0B);
  static const Color lateRed = Color(0xFFEF4444);

  // Consistent spacing scale.
  static const double spaceXs = 4;
  static const double spaceSm = 8;
  static const double spaceMd = 16;
  static const double spaceLg = 24;
  static const double spaceXl = 32;

  // Rounded corner radii.
  static const double radiusSm = 12;
  static const double radiusMd = 20;
  static const double radiusLg = 24;

  // Smooth animation timings.
  static const Duration animFast = Duration(milliseconds: 200);
  static const Duration animMedium = Duration(milliseconds: 300);
  static const Curve animCurve = Curves.easeOutCubic;
}
