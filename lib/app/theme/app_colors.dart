import 'package:flutter/material.dart';

class AppColors {
  // Brand Colors
  static Color _primary = const Color(0xFF00C6A8); // Emerald Green
  static Color _primaryDark = const Color(0xFF00A89A); // Deep Emerald

  /// Accent colors; they follow the theme picked in settings.
  static Color get primary => _primary;
  static Color get primaryDark => _primaryDark;

  static void applyAccent({required Color primary, required Color primaryDark}) {
    _primary = primary;
    _primaryDark = primaryDark;
  }

  static const Color secondary = Color(0xFF00796B); // Teal

  /// Teal for text and icons; lighter in dark mode, where [secondary] is too
  /// dark to read.
  static Color secondaryText(bool isDark) =>
      isDark ? const Color(0xFF4DB6AC) : secondary;

  static const Color accent = Color(0xFFFF7A1A); // Orange accent
  static const Color accentLight = Color(0xFFFFE8D6); // Orange soft tint

  // Gradients
  static LinearGradient get primaryGradient => LinearGradient(
    colors: [_primary, _primaryDark],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static const LinearGradient splashGradient = LinearGradient(
    colors: [Color(0xFF00C6A8), Color(0xFF00A89A)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient cardGradientLight = LinearGradient(
    colors: [Color(0xFFFFFFFF), Color(0xFFF8FBFB)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Background & Surfaces (Light)
  static const Color background = Color(0xFFF7F9FA); // Off-white / light gray
  static const Color surface = Color(0xFFFFFFFF); // White surface
  static const Color surfaceVariant = Color(0xFFF1F5F9); // Light slate surface
  static const Color cardSurface = Color(0xFFFFFFFF);

  // Background & Surfaces (Dark)
  static const Color backgroundDark = Color(0xFF0F172A); // Deep slate dark
  static const Color surfaceDark = Color(0xFF1E293B); // Dark slate surface
  static const Color surfaceVariantDark = Color(0xFF334155);

  // Text Colors (Light)
  static const Color textPrimary = Color(0xFF1D2A39); // Dark charcoal
  static const Color textSecondary = Color(0xFF5F6B7A); // Medium slate gray
  static const Color textMuted = Color(0xFF94A3B8); // Muted gray
  static const Color textOnPrimary = Colors.white;

  // Text Colors (Dark)
  static const Color textPrimaryDark = Color(0xFFF8FAFC);
  static const Color textSecondaryDark = Color(0xFF94A3B8);

  // Borders & Dividers
  static const Color border = Color(0xFFE2E8F0); // Subtle border
  static const Color borderDark = Color(0xFF334155);
  static const Color divider = Color(0xFFEEF2F6);

  // Status & Feedback
  static const Color success = Color(0xFF10B981);
  static const Color error = Color(0xFFE53935);
  static const Color warning = Color(0xFFF59E0B);
  static const Color info = Color(0xFF3B82F6);

  // Soft Badges / Chips
  static const Color easyBadge = Color(0xFFD1FAE5);
  static const Color easyBadgeText = Color(0xFF065F46);
  static const Color mediumBadge = Color(0xFFFEF3C7);
  static const Color mediumBadgeText = Color(0xFF92400E);
  static const Color hardBadge = Color(0xFFFEE2E2);
  static const Color hardBadgeText = Color(0xFF991B1B);
}
