import 'package:flutter/material.dart';

import '../../app/theme/app_colors.dart';
import '../constants/shadows.dart';
import '../constants/shapes.dart';

class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool elevated;
  final bool loading;
  final bool enabled;
  final bool useGradient;
  final Widget? icon;

  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.elevated = true,
    this.loading = false,
    this.enabled = true,
    this.useGradient = true,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final isInteractive = enabled && !loading && onPressed != null;

    if (useGradient && isInteractive) {
      return Container(
        height: 52,
        decoration: BoxDecoration(
          gradient: AppColors.primaryGradient,
          borderRadius: AppShapes.buttonRadius,
          boxShadow: elevated ? AppShadows.primaryButton : null,
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: AppShapes.buttonRadius,
            onTap: onPressed,
            child: Center(
              child: _buildChild(context),
            ),
          ),
        ),
      );
    }

    return ElevatedButton(
      onPressed: isInteractive ? onPressed : null,
      style: ElevatedButton.styleFrom(
        backgroundColor: enabled ? AppColors.primary : AppColors.border,
        foregroundColor: Colors.white,
        disabledBackgroundColor: AppColors.border,
        disabledForegroundColor: AppColors.textMuted,
        minimumSize: const Size.fromHeight(52),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        shape: const RoundedRectangleBorder(borderRadius: AppShapes.buttonRadius),
        elevation: elevated ? 2 : 0,
      ),
      child: _buildChild(context),
    );
  }

  Widget _buildChild(BuildContext context) {
    if (loading) {
      return const SizedBox(
        width: 22,
        height: 22,
        child: CircularProgressIndicator(
          strokeWidth: 2.5,
          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
        ),
      );
    }

    if (icon != null) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          icon!,
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      );
    }

    return Text(
      label,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 16,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}

