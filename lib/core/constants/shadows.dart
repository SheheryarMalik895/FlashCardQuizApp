import 'package:flutter/material.dart';

import '../../app/theme/app_colors.dart';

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

  // Primary button glow, tinted with the current accent
  static List<BoxShadow> get primaryButton => [
    BoxShadow(
      color: AppColors.primary.withValues(alpha: 0.2),
      blurRadius: 14,
      offset: const Offset(0, 6),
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
