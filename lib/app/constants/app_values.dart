import 'package:flutter/material.dart';

class AppValues {
  // Paddings
  static const double paddingS = 8;
  static const double paddingM = 16;
  static const double paddingL = 24;

  // Radius
  static const double radiusM = 20;
  static const double radiusL = 24;
  static const double radiusXL = 30;

  // Shadows
  static final List<BoxShadow> lightShadow = [
    BoxShadow(
      color: Colors.black26,
      blurRadius: 8,
      offset: Offset(0, 4),
    )
  ];

  static final List<BoxShadow> mediumShadow = [
    BoxShadow(
      color: Colors.black26,
      blurRadius: 12,
      offset: Offset(0, 6),
    )
  ];

  static final List<BoxShadow> heavyShadow = [
    BoxShadow(
      color: Colors.black38,
      blurRadius: 16,
      offset: Offset(0, 8),
    )
  ];
}
