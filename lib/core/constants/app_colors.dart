
import 'package:flutter/material.dart';

abstract class AppColors {
  AppColors._();

  // Brand Colors
  static const Color primary = Color(0xFFCC8800);
  static const Color secondary = Color(0xFF510300);

  // Background Colors
  static const Color background = Color(0xFFFFFEFC);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color inputFill = Color(0xFFF1F1F1);

  // Text Colors
  static const Color textPrimary = Color(0xFF292524);
  static const Color textSecondary = Color(0xFF79716C);
  static const Color hint = Color(0xFFA8A29E);

  // Border Colors
  static const Color inputBorder = Color(0xFFE7E1D8);
  static const Color divider = Color(0xFFEEEEEE);

  // Status Colors
  static const Color success = Color(0xFF22A06B);
  static const Color error = Color(0xFFD32F2F);
  static const Color warning = Color(0xFFE6A000);

  // Basic Colors
  static const Color white = Colors.white;
  static const Color black = Colors.black;
}
