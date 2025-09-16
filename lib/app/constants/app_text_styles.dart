import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTextStyles {
  static const heading1 = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: AppColors.white,
    shadows: [
      Shadow(color: Colors.black26, blurRadius: 4, offset: Offset(2, 2)),
    ],
  );

  static const heading2 = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: AppColors.white,
  );

  static const subheading = TextStyle(
    fontSize: 16,
    color: AppColors.white70,
  );

  static const bodyWhite = TextStyle(
    fontSize: 16,
    color: AppColors.white,
  );

  static const bodyAccentOrange = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: AppColors.orangeAccent,
  );

  static const bodyAccentYellow = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.accentYellow,
  );

  static const bodyAccentGreen = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: AppColors.accentGreen,
  );

  static const button = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: AppColors.white,
  );
}
