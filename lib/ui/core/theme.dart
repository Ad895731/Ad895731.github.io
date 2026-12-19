import 'package:flutter/material.dart';

/// Obsidian dark minimal engineer color palette and typography.
class PortfolioColors {
  const PortfolioColors._();

  static const Color canvas = Color(0xFF090B0E);
  static const Color surface = Color(0xFF10141A);
  static const Color surfaceElevated = Color(0xFF141921);
  static const Color chipBg = Color(0xFF151B23);

  static const Color border = Color(0xFF1E2530);
  static const Color borderStrong = Color(0xFF2B3544);

  static const Color textPrimary = Color(0xFFF3F4F6);
  static const Color textSecondary = Color(0xFF9CA3AF);
  static const Color textMuted = Color(0xFF6B7280);

  static const Color accent = Color(0xFF10B981);
  static const Color accentBright = Color(0xFF34D399);
  static const Color accentSoft = Color(0x1F10B981);
  static const Color accentBorder = Color(0x5510B981);
  static const Color warningSoft = Color(0x1FF59E0B);
  static const Color warning = Color(0xFFFBBF24);
}

class PortfolioSpacing {
  const PortfolioSpacing._();

  static const double maxContentWidth = 1140.0;
  static const double mobileBreakpoint = 720.0;
  static const double tabletBreakpoint = 980.0;
  static const double sectionVerticalDesktop = 96.0;
  static const double sectionVerticalMobile = 64.0;

  static double horizontalPadding(double width) {
    if (width < 480) return 20;
    if (width < mobileBreakpoint) return 24;
    if (width < tabletBreakpoint) return 36;
    return 48;
  }
}

class PortfolioTypography {
  const PortfolioTypography._();

  static const String sansFamily = 'Inter';
  static const List<String> sansFallback = [
    '-apple-system',
    'BlinkMacSystemFont',
    'Segoe UI',
    'Roboto',
    'Helvetica Neue',
    'Arial',
    'sans-serif',
  ];

  static const String monoFamily = 'JetBrains Mono';
  static const List<String> monoFallback = [
    'ui-monospace',
    'SFMono-Regular',
    'Menlo',
    'Monaco',
    'Consolas',
    'monospace',
  ];

  static TextStyle display(double fontSize) => TextStyle(
    fontFamily: sansFamily,
    fontFamilyFallback: sansFallback,
    fontSize: fontSize,
    fontWeight: FontWeight.w700,
    height: 1.06,
    letterSpacing: -fontSize * 0.035,
    color: PortfolioColors.textPrimary,
  );

  static TextStyle sectionTitle(bool compact) => TextStyle(
    fontFamily: sansFamily,
    fontFamilyFallback: sansFallback,
    fontSize: compact ? 28 : 36,
    fontWeight: FontWeight.w700,
    height: 1.15,
    letterSpacing: -0.9,
    color: PortfolioColors.textPrimary,
  );

  static TextStyle cardTitle({double size = 20}) => TextStyle(
    fontFamily: sansFamily,
    fontFamilyFallback: sansFallback,
    fontSize: size,
    fontWeight: FontWeight.w600,
    height: 1.25,
    letterSpacing: -0.4,
    color: PortfolioColors.textPrimary,
  );

  static TextStyle body({
    double size = 15.5,
    Color color = PortfolioColors.textSecondary,
    double height = 1.65,
    FontWeight weight = FontWeight.w400,
  }) => TextStyle(
    fontFamily: sansFamily,
    fontFamilyFallback: sansFallback,
    fontSize: size,
    fontWeight: weight,
    height: height,
    color: color,
  );

  static TextStyle mono({
    double size = 12.5,
    Color color = PortfolioColors.textSecondary,
    FontWeight weight = FontWeight.w500,
    double letterSpacing = 0.2,
  }) => TextStyle(
    fontFamily: monoFamily,
    fontFamilyFallback: monoFallback,
    fontSize: size,
    fontWeight: weight,
    height: 1.4,
    letterSpacing: letterSpacing,
    color: color,
  );
}

ThemeData buildPortfolioTheme() {
  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: PortfolioColors.canvas,
    fontFamily: PortfolioTypography.sansFamily,
    fontFamilyFallback: PortfolioTypography.sansFallback,
    colorScheme: const ColorScheme.dark(
      primary: PortfolioColors.accent,
      onPrimary: Color(0xFF04140E),
      secondary: PortfolioColors.accentBright,
      surface: PortfolioColors.surface,
      onSurface: PortfolioColors.textPrimary,
      outline: PortfolioColors.border,
    ),
    dividerColor: PortfolioColors.border,
    splashColor: PortfolioColors.accentSoft,
    highlightColor: Colors.transparent,
    scrollbarTheme: ScrollbarThemeData(
      thumbColor: WidgetStateProperty.all(PortfolioColors.borderStrong),
      radius: const Radius.circular(999),
      thickness: WidgetStateProperty.all(6),
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: PortfolioColors.surfaceElevated,
      contentTextStyle: PortfolioTypography.mono(
        size: 12.5,
        color: PortfolioColors.textPrimary,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: const BorderSide(color: PortfolioColors.accentBorder),
      ),
      behavior: SnackBarBehavior.floating,
    ),
  );
}
