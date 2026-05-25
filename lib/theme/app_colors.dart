import 'package:flutter/material.dart';

/// Professional color palette for The Fashion Boutique.
/// Clean, modern light theme with excellent contrast and accessibility.
abstract final class AppColors {
  // Backgrounds - Clean light theme
  static const Color background = Color(0xFFFAFAFA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceContainerLow = Color(0xFFF5F5F5);
  static const Color surfaceContainer = Color(0xFFEFEFEF);
  static const Color surfaceContainerHigh = Color(0xFFE8E8E8);
  static const Color surfaceContainerHighest = Color(0xFFE0E0E0);
  static const Color surfaceBright = Color(0xFFFCFCFC);
  static const Color surfaceContainerLowest = Color(0xFFF0F0F0);

  // Primary - Modern Teal/Blue-Green for professional appeal
  static const Color primary = Color(0xFF0D7C7C);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color secondary = Color(0xFF006B6B);
  static const Color tertiary = Color(0xFF5FA39A);
  static const Color tertiaryContainer = Color(0xFF7BB3AA);

  // Text and other elements
  static const Color onSurface = Color(0xFF1A1A1A);
  static const Color onSurfaceVariant = Color(0xFF666666);
  static const Color outline = Color(0xFFBBBBBB);
  static const Color outlineVariant = Color(0xFFDDDDDD);

  // Status colors
  static const Color error = Color(0xFFE74C3C);
  static const Color errorDim = Color(0xFFC0392B);
  static const Color onPrimaryFixed = Color(0xFFFFFFFF);

  /// Glass app bar / bottom bar fill (95% opacity over content).
  static Color glassOverlay = surface.withValues(alpha: 0.95);
}
