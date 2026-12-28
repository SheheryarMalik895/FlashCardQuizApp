import 'package:flutter/material.dart';

import '../../app/theme/app_colors.dart';
import '../../data/models/flashcard_model.dart';
import '../constants/shapes.dart';

/// Shows how well a card is known: New, Learning, Mastered or Hard.
class LevelBadge extends StatelessWidget {
  final FlashcardModel card;

  const LevelBadge({super.key, required this.card});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final level = card.learningLevel;
    final (Color bg, Color fg) = switch (level) {
      'New' => isDark
          ? (const Color(0xFF334155), const Color(0xFFCBD5E1))
          : (const Color(0xFFE2E8F0), const Color(0xFF475569)),
      'Mastered' => isDark
          ? (const Color(0xFF064E3B), const Color(0xFFA7F3D0))
          : (AppColors.easyBadge, AppColors.easyBadgeText),
      'Hard' => isDark
          ? (const Color(0xFF7F1D1D), const Color(0xFFFECACA))
          : (AppColors.hardBadge, AppColors.hardBadgeText),
      _ => isDark
          ? (const Color(0xFF78350F), const Color(0xFFFDE68A))
          : (AppColors.mediumBadge, AppColors.mediumBadgeText),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(color: bg, borderRadius: AppShapes.chipRadius),
      child: Text(
        level,
        style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: fg),
      ),
    );
  }
}
