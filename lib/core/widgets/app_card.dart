import 'package:flutter/material.dart';

import '../../app/theme/app_colors.dart';
import '../constants/shadows.dart';
import '../constants/shapes.dart';

class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;
  final Color? color;
  final Border? border;
  final List<BoxShadow>? shadows;

  const AppCard({
    super.key,
    required this.child,
    this.padding,
    this.onTap,
    this.color,
    this.border,
    this.shadows,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardColor = color ?? Theme.of(context).cardTheme.color ?? AppColors.surface;

    final content = Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: AppShapes.cardRadius,
        border: border ??
            Border.all(
              color: isDark ? AppColors.borderDark : AppColors.border,
            ),
        boxShadow: shadows ?? AppShadows.card,
      ),
      padding: padding ?? const EdgeInsets.all(16),
      child: child,
    );

    if (onTap != null) {
      return Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: AppShapes.cardRadius,
          onTap: onTap,
          child: content,
        ),
      );
    }

    return content;
  }
}

