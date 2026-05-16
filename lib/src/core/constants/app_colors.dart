import 'package:flutter/material.dart';

class AppColors {
  const AppColors._();

  static const dustGrey = Color(0xFFDAD7CD);
  static const bgGray100 = Color(0xFFF3f4f6);
  static const drySage = Color(0xFFA3B18A);
  static const fern = Color(0xFF588157);
  static const hunterGreen = Color(0xFF3A5A40);
  static const pineTeal = Color(0xFF344E41);

  static const white = Color(0xFFFFFFFF);
  static const background = Color(0xFFF5F3EC);
  static const darkBackground = pineTeal;
  static const surface = Color(0xFFFFFFFF);
  static const softSurface = Color(0xFFEFEEE7);
  static const border = Color(0xFFE2DED2);
  static const primary = hunterGreen;
  static const secondary = fern;
  static const accent = drySage;
  static const textPrimary = Color(0xFF15251D);
  static const textSecondary = Color(0xFF687269);
  static const textOnDark = Color(0xFFF6F7F1);
  static const mutedOnDark = Color(0xFFC8D0C1);
  static const success = Color(0xFF198754);
  static const warning = Color(0xFFD9911F);
  static const error = Color(0xFFCB3A31);

  static const brandGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [pineTeal, hunterGreen, fern],
  );
}
