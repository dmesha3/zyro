import 'package:flutter/material.dart';

class AppColors {
  const AppColors._();

  // Zyro brand palette
  static const dustGrey = Color(0xFFDAD7CD);
  static const drySage = Color(0xFFA3B18A);
  static const fern = Color(0xFF588157);
  static const hunterGreen = Color(0xFF3A5A40);
  static const pineTeal = Color(0xFF344E41);

  // App UI colors
  static const white = Color(0xFFFFFFFF);
  static const background = Color(0xFFF7F7F2);
  static const surface = white;

  static const primary = hunterGreen;
  static const secondary = fern;
  static const accent = drySage;

  static const textPrimary = pineTeal;
  static const textSecondary = Color(0xFF6B776C);
  static const border = Color(0xFFE4E1D8);

  // Feedback colors
  static const success = Color(0xFF16A34A);
  static const warning = Color(0xFFF59E0B);
  static const error = Color(0xFFDC2626);

  static const primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      pineTeal,
      hunterGreen,
      fern,
    ],
  );
}