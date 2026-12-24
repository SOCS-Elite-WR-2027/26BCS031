import 'package:material_ui/material_ui.dart';
import 'package:morning_momentum/core/theme/app_tokens.dart';

/// Material 3 light and dark themes using soft blue, white, and light grey.
abstract final class AppTheme {
  static ThemeData light() {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppTokens.primaryBlue,
      brightness: Brightness.light,
      primary: AppTokens.primaryBlue,
      onPrimary: AppTokens.pureWhite,
      primaryContainer: AppTokens.iceBlue,
      onPrimaryContainer: const Color(0xFF1E3A8A),
      secondary: const Color(0xFF64748B),
      secondaryContainer: const Color(0xFFF1F5F9),
      onSecondaryContainer: AppTokens.textPrimaryLight,
      surface: AppTokens.pureWhite,
      onSurface: AppTokens.textPrimaryLight,
      onSurfaceVariant: AppTokens.textSecondaryLight,
      outlineVariant: AppTokens.lightBorder,
    );
    return _baseTheme(
      colorScheme,
      scaffoldBg: AppTokens.lightCanvas,
      cardColor: AppTokens.pureWhite,
      borderColor: AppTokens.lightBorder,
    );
  }

  static ThemeData dark() {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppTokens.softBlue,
      brightness: Brightness.dark,
      primary: AppTokens.softBlue,
      surface: AppTokens.darkSurface,
      outlineVariant: AppTokens.darkBorder,
    );
    return _baseTheme(
      colorScheme,
      scaffoldBg: AppTokens.darkCanvas,
      cardColor: AppTokens.darkSurface,
      borderColor: AppTokens.darkBorder,
    );
  }

  static ThemeData _baseTheme(
    ColorScheme colorScheme, {
    required Color scaffoldBg,
    required Color cardColor,
    required Color borderColor,
  }) {
    final baseText = Typography.material2021().englishLike;

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: scaffoldBg,
      textTheme: baseText.apply(
        bodyColor: colorScheme.onSurface,
        displayColor: colorScheme.onSurface,
      ),
      appBarTheme: AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: scaffoldBg,
        foregroundColor: colorScheme.onSurface,
      ),
      cardTheme: CardThemeData(
        color: cardColor,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTokens.radiusMd),
          side: BorderSide(color: borderColor, width: 1),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: cardColor,
        elevation: 0,
        height: 70,
        indicatorColor: colorScheme.primaryContainer,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: colorScheme.primary,
        inactiveTrackColor: colorScheme.primary.withValues(alpha: 0.16),
        thumbColor: colorScheme.primary,
        overlayColor: colorScheme.primary.withValues(alpha: 0.12),
        trackHeight: 4,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: scaffoldBg,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppTokens.radiusSm),
          borderSide: BorderSide(color: borderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppTokens.radiusSm),
          borderSide: BorderSide(color: borderColor),
        ),
      ),
    );
  }
}
