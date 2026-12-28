import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../core/constants/shapes.dart';
import '../../../core/constants/spacing.dart';
import '../../../core/widgets/app_button.dart';
import '../controllers/onboarding_controller.dart';

class OnboardingView extends StatelessWidget {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    final OnboardingController ctrl = Get.find();

    final pages = [
      {
        'icon': Icons.edit_note_rounded,
        'title': 'Create Flashcards',
        'desc':
            'Add your own custom flashcards with questions, answers, categories, and difficulty levels — all in seconds.',
      },
      {
        'icon': Icons.menu_book_rounded,
        'title': 'Study Easily',
        'desc':
            'Flip through cards, reveal answers, and track your progress. Study at your own pace, anytime.',
      },
      {
        'icon': Icons.emoji_events_rounded,
        'title': 'Track Progress',
        'desc':
            'See your learning streak, daily goal, and how many cards you have mastered in every category.',
      },
    ];

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final titleColor = isDark ? AppColors.textPrimaryDark : AppColors.textPrimary;
    final mutedColor = isDark ? AppColors.textSecondaryDark : AppColors.textSecondary;

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.surface,
      body: SafeArea(
        child: Padding(
          padding: AppSpacing.pagePadding,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: ctrl.skip,
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: const Size(0, 0),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(
                    'Skip',
                    style: AppTextStyles.textTheme.bodyMedium?.copyWith(
                      color: mutedColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: PageView.builder(
                  controller: ctrl.pageController,
                  itemCount: pages.length,
                  onPageChanged: (i) => ctrl.pageIndex.value = i,
                  itemBuilder: (context, index) {
                    final page = pages[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 160,
                            height: 160,
                            decoration: BoxDecoration(
                              color: AppColors.primary.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(32),
                            ),
                            child: Center(
                              child: Icon(
                                page['icon'] as IconData,
                                size: 80,
                                color: AppColors.accent,
                              ),
                            ),
                          ),
                          const SizedBox(height: 32),
                          Text(
                            page['title'] as String,
                            style: AppTextStyles.textTheme.headlineLarge?.copyWith(
                              fontWeight: FontWeight.w800,
                              color: titleColor,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 12),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Text(
                              page['desc'] as String,
                              style: AppTextStyles.textTheme.bodyMedium?.copyWith(
                                color: mutedColor,
                                height: 1.5,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  3,
                  (i) => Obx(
                    () => AnimatedContainer(
                      duration: const Duration(milliseconds: 240),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: ctrl.pageIndex.value == i ? 28 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: ctrl.pageIndex.value == i
                            ? AppColors.primary
                            : (isDark ? AppColors.borderDark : AppColors.border),
                        borderRadius: AppShapes.pillRadius,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Obx(
                () => AppButton(
                  label: ctrl.pageIndex.value == 2 ? 'Get Started' : 'Next',
                  icon: const Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 20),
                  onPressed: ctrl.next,
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}
