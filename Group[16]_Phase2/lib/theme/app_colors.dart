import 'package:flutter/material.dart';

/// Centralized color palette and design tokens for StayEase.
class AppColors {
  AppColors._();

  // Brand & Semantic Colors
  static const Color primary = Color(0xFF0B5FA5); // Ocean Blue
  static const Color primaryDark = Color(0xFF084A82); // Deep Sea
  static const Color primaryLight = Color(0xFFE6F0FA); // Sky Tint
  static const Color accent = Color(0xFFF5A623); // Amber
  static const Color accentLight = Color(0xFFFEF3D6); // Warm Amber Tint
  static const Color success = Color(0xFF16A34A); // Green
  static const Color error = Color(0xFFDC2626); // Red

  // Light Surface & Text Colors
  static const Color background = Color(0xFFF7F9FC); // Mist
  static const Color surface = Color(0xFFFFFFFF); // White
  static const Color textPrimary = Color(0xFF0F172A); // Ink
  static const Color textSecondary = Color(0xFF64748B); // Slate
  static const Color divider = Color(0xFFE2E8F0); // Cloud
  static const Color inputFill = Color(0xFFF8FAFC);

  // Dark Surface & Text Colors
  static const Color darkBackground = Color(0xFF0F172A);
  static const Color darkSurface = Color(0xFF1E293B);
  static const Color darkTextPrimary = Color(0xFFF8FAFC);
  static const Color darkTextSecondary = Color(0xFF94A3B8);
  static const Color darkDivider = Color(0xFF334155);
  static const Color darkInputFill = Color(0xFF0F172A);
}

/// 4px grid spacing and corner radius constants.
class AppSpacing {
  AppSpacing._();

  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 12.0;
  static const double lg = 16.0;
  static const double xl = 24.0;
  static const double xxl = 32.0;

  static const double cardRadius = 12.0;
  static const double buttonRadius = 12.0;
  static const double chipRadius = 20.0;
}
