import 'package:flutter/material.dart';

abstract class AppColors {
  AppColors._();

  // Brand Colors
  static const Color primary = Color(0xFFCC8800);
  static const Color secondary = Color(0xFF510300);
  static const Color maroon = Color(0xFF5C0909);
  static const Color goldAccent = Color(0xFFF4C353);

  // Background Colors
  static const Color background = Color(0xFFFFFEFC);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color creamSurface = Color(0xFFFDF6E7);
  static const Color creamChip = Color(0xFFFAF3E3);
  static const Color inputFill = Color(0xFFF1F1F1);

  // Text Colors
  static const Color textPrimary = Color(0xFF292524);
  static const Color textSecondary = Color(0xFF79716C);
  static const Color hint = Color(0xFFA8A29E);

  // Border Colors
  static const Color inputBorder = Color(0xFFE7E1D8);
  static const Color cardBorder = Color(0xFFECE5DA);
  static const Color divider = Color(0xFFEEEEEE);

  // Status Colors
  static const Color success = Color(0xFF22A06B);
  static const Color successBg = Color(0xFFE8F7F0);
  static const Color error = Color(0xFFD32F2F);
  static const Color cancelledBg = Color(0xFFFCECEC);
  static const Color warning = Color(0xFFE6A000);
  static const Color pendingBg = Color(0xFFFFF6DF);

  // Basic Colors
  static const Color white = Colors.white;
  static const Color black = Colors.black;
}
