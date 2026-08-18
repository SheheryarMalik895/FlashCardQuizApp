import 'package:flutter/material.dart';

class AppShadows {
  // Subtle card shadow
  static const List<BoxShadow> card = [
    BoxShadow(
      color: Color(0x0A0F172A),
      blurRadius: 10,
      offset: Offset(0, 4),
    ),
  ];

  // Elevated card shadow
  static const List<BoxShadow> elevatedCard = [
    BoxShadow(
      color: Color(0x120F172A),
      blurRadius: 16,
      offset: Offset(0, 6),
    ),
  ];

  // Primary emerald button glow
  static const List<BoxShadow> primaryButton = [
    BoxShadow(
      color: Color(0x3300C6A8),
      blurRadius: 14,
      offset: Offset(0, 6),
    ),
  ];

  // Soft bottom navigation bar shadow
  static const List<BoxShadow> bottomNav = [
    BoxShadow(
      color: Color(0x0F000000),
      blurRadius: 20,
      offset: Offset(0, -4),
    ),
  ];
}
