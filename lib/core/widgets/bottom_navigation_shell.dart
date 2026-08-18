import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app/theme/app_colors.dart';
import '../constants/shadows.dart';
import '../services/settings_service.dart';
import '../../features/home/controllers/home_controller.dart';

class BottomNavigationShell extends StatelessWidget {
  const BottomNavigationShell({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController controller = Get.find();
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final settings = Get.isRegistered<SettingsService>() ? Get.find<SettingsService>() : null;

    return Obx(() {
      final idx = controller.tabIndex.value.clamp(0, 4);
      final activeColor = settings?.primaryColor.value ?? AppColors.primary;

      return Container(
        decoration: BoxDecoration(
          color: isDark ? AppColors.surfaceDark : AppColors.surface,
          boxShadow: isDark ? [] : AppShadows.bottomNav,
          border: Border(
            top: BorderSide(
              color: isDark ? AppColors.borderDark : AppColors.border,
              width: 0.8,
            ),
          ),
        ),
        child: SafeArea(
          top: false,
          child: BottomNavigationBar(
            currentIndex: idx,
            onTap: controller.changeTab,
            selectedItemColor: activeColor,
            unselectedItemColor: isDark ? AppColors.textSecondaryDark : AppColors.textSecondary,
            backgroundColor: isDark ? AppColors.surfaceDark : AppColors.surface,
            elevation: 0,
            type: BottomNavigationBarType.fixed,
            selectedFontSize: 11,
            unselectedFontSize: 11,
            selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w700),
            unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500),
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home_outlined),
                activeIcon: Icon(Icons.home_rounded),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.style_outlined),
                activeIcon: Icon(Icons.style_rounded),
                label: 'Cards',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.grid_view_outlined),
                activeIcon: Icon(Icons.grid_view_rounded),
                label: 'Topics',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.favorite_outline_rounded),
                activeIcon: Icon(Icons.favorite_rounded),
                label: 'Saved',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.settings_outlined),
                activeIcon: Icon(Icons.settings_rounded),
                label: 'Settings',
              ),
            ],
          ),
        ),
      );
    });
  }
}

