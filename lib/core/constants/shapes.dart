import 'package:flutter/material.dart';

class AppShapes {
  // Border Radii
  static const BorderRadius cardRadius = BorderRadius.all(Radius.circular(16));
  static const BorderRadius buttonRadius = BorderRadius.all(Radius.circular(14));
  static const BorderRadius inputRadius = BorderRadius.all(Radius.circular(12));
  static const BorderRadius badgeRadius = BorderRadius.all(Radius.circular(8));
  static const BorderRadius chipRadius = BorderRadius.all(Radius.circular(10));
  static const BorderRadius pillRadius = BorderRadius.all(Radius.circular(999));
  static const BorderRadius bottomSheetRadius = BorderRadius.vertical(
    top: Radius.circular(24),
  );

  // Raw Radius values (doubles)
  static const double cardRadiusVal = 16.0;
  static const double buttonRadiusVal = 14.0;
  static const double inputRadiusVal = 12.0;
  static const double badgeRadiusVal = 8.0;
}
