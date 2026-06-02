import 'package:flutter/material.dart';

class AppColors {
  const AppColors._();

  static const primary = Color(0xFF9FE470);
  static const secondary = Color(0xFF153403);
  static const white = Color(0xFFFFFFFF);
  static const black = Color(0xFF000000);

  static const bgGray100 = Color(0xFFF3F4F6);
  static const bgGray200 = Color(0xFFe5e7eb);
  static const bgGray300 = Color(0xFFd1d5db);
  static const bgGray400 = Color(0xFF9ca3af);
  static const bgGray500 = Color(0xFF6b7280);
  static const gray = Color(0xFFefefed);
  static const background = Color(0xFFF9FAFB);
  static const darkBackground = secondary;
  static const surface = white;
  static const softSurface = Color(0xFFF2F4F7);
  static const border = Color(0xFFE4E7EC);
  static const accent = primary;
  static const textPrimary = black;
  static const textSecondary = Color(0xFF667085);
  static const textOnDark = white;
  static const mutedOnDark = Color(0xFFD0D5DD);
  static const success = primary;
  static const warning = Color(0xFFD9911F);
  static const error = Color(0xFFCB3A31);

  static const transparent = Colors.transparent;

  static const brandGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [secondary, primary],
  );
}
