import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/constants/shapes.dart';
import '../../../core/constants/spacing.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../data/data_sources/predefined_flashcards_data.dart';
import '../../../data/models/flashcard_model.dart';
import '../controllers/flashcard_controller.dart';

class AddEditFlashcardView extends StatefulWidget {
  const AddEditFlashcardView({super.key});

  @override
  State<AddEditFlashcardView> createState() => _AddEditFlashcardViewState();
}

class _AddEditFlashcardViewState extends State<AddEditFlashcardView> {
  final FlashcardController ctrl = Get.find();
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _questionCtrl;
  late final TextEditingController _answerCtrl;
  late final TextEditingController _categoryCtrl;
  late final TextEditingController _topicCtrl;
  String difficulty = 'medium';
  bool isFavorite = false;

  final List<String> _suggestedCategories = [
    'AI',
    'Web Dev',
    'Algorithms',
    'Programming',
    'Database',
    'Dart',
    'General',
  ];

  @override
  void initState() {
    super.initState();
    final arg = Get.arguments as FlashcardModel?;
    _questionCtrl = TextEditingController(text: arg?.question ?? '');
    _answerCtrl = TextEditingController(text: arg?.answer ?? '');
    _categoryCtrl = TextEditingController(text: arg?.categoryName ?? 'General');
    _topicCtrl = TextEditingController(text: arg?.topic ?? '');
    if (arg != null) {
      difficulty = arg.difficulty;
      isFavorite = arg.isFavorite;
    }
  }

  @override
  void dispose() {
    _questionCtrl.dispose();
    _answerCtrl.dispose();
    _categoryCtrl.dispose();
    _topicCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final editing = Get.arguments != null;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final currentCategory = _categoryCtrl.text.trim().isEmpty ? 'General' : _categoryCtrl.text.trim();
    final currentTopic = _topicCtrl.text.trim();
    final suggestedTopics = PredefinedFlashcardsData.getSuggestedTopicsForCategory(currentCategory);
    final questionSuggestions = currentTopic.isNotEmpty
        ? PredefinedFlashcardsData.getSuggestedQuestionsForTopic(currentTopic, category: currentCategory)
        : const <QuestionSuggestion>[];

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(editing ? 'Edit Flashcard' : 'Add Flashcard'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Get.back(),
        ),
      ),
      body: SingleChildScrollView(
        padding: AppSpacing.pagePadding,
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppTextField(
                      controller: _questionCtrl,
                      label: 'Question',
                      hint: 'e.g. What is the capital of France?',
                      maxLines: 3,
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) {
                          return 'Please enter a question';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    AppTextField(
                      controller: _answerCtrl,
                      label: 'Answer',
                      hint: 'e.g. Paris',
                      maxLines: 3,
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) {
                          return 'Please enter the answer';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    AppTextField(
                      controller: _categoryCtrl,
                      label: 'Category',
                      hint: 'e.g. AI, Web Dev, Algorithms, Dart',
                      onChanged: (_) => setState(() {}),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: _suggestedCategories.map((cat) {
                        final isSelected = _categoryCtrl.text.trim().toLowerCase() == cat.toLowerCase();
                        return InkWell(
                          borderRadius: AppShapes.chipRadius,
                          onTap: () {
                            setState(() {
                              _categoryCtrl.text = cat;
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppColors.primary.withValues(alpha: isDark ? 0.25 : 0.15)
                                  : (isDark ? AppColors.surfaceVariantDark : AppColors.surfaceVariant),
                              borderRadius: AppShapes.chipRadius,
                              border: Border.all(
                                color: isSelected
                                    ? AppColors.primary
                                    : (isDark ? AppColors.borderDark : AppColors.border),
                              ),
                            ),
                            child: Text(
                              cat,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: isSelected
                                    ? AppColors.primary
                                    : (isDark ? AppColors.textSecondaryDark : AppColors.textSecondary),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 20),

                    // Topic Input & Topic Suggestions
                    AppTextField(
                      controller: _topicCtrl,
                      label: 'Topic (Optional)',
                      hint: 'e.g. Machine Learning, Null Safety, SQL Queries',
                      onChanged: (_) => setState(() {}),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Suggested Topics for $currentCategory',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: suggestedTopics.map((topic) {
                        final isSelected = _topicCtrl.text.trim().toLowerCase() == topic.toLowerCase();
                        return InkWell(
                          borderRadius: AppShapes.chipRadius,
                          onTap: () {
                            setState(() {
                              if (isSelected) {
                                _topicCtrl.text = '';
                              } else {
                                _topicCtrl.text = topic;
                              }
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppColors.secondary.withValues(alpha: isDark ? 0.25 : 0.15)
                                  : (isDark ? AppColors.surfaceVariantDark : AppColors.surfaceVariant),
                              borderRadius: AppShapes.chipRadius,
                              border: Border.all(
                                color: isSelected
                                    ? AppColors.secondary
                                    : (isDark ? AppColors.borderDark : AppColors.border),
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (isSelected) ...[
                                  const Icon(Icons.check_rounded, size: 14, color: AppColors.secondary),
                                  const SizedBox(width: 4),
                                ],
                                Text(
                                  topic,
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: isSelected
                                        ? AppColors.secondary
                                        : (isDark ? AppColors.textSecondaryDark : AppColors.textSecondary),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),

                    // Question Suggestions Section when Topic is Selected
                    if (questionSuggestions.isNotEmpty) ...[
                      const SizedBox(height: 18),
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: isDark ? const Color(0xFF1E293B) : const Color(0xFFF8FAFC),
                          borderRadius: AppShapes.cardRadius,
                          border: Border.all(
                            color: AppColors.secondary.withValues(alpha: isDark ? 0.4 : 0.3),
                            width: 1.2,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFFEF3C7),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: const Text('💡', style: TextStyle(fontSize: 16)),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Suggested Questions for "$currentTopic"',
                                        style: TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w700,
                                          color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimary,
                                        ),
                                      ),
                                      Text(
                                        'Tap any question to auto-fill question, answer & difficulty',
                                        style: TextStyle(
                                          fontSize: 11,
                                          color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            ...questionSuggestions.map((sug) {
                              final isMatch = _questionCtrl.text.trim() == sug.question.trim();
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 8),
                                child: InkWell(
                                  borderRadius: AppShapes.inputRadius,
                                  onTap: () {
                                    setState(() {
                                      _questionCtrl.text = sug.question;
                                      _answerCtrl.text = sug.answer;
                                      difficulty = sug.difficulty;
                                      if (sug.topic.isNotEmpty) {
                                        _topicCtrl.text = sug.topic;
                                      }
                                    });
                                    Get.snackbar(
                                      'Auto-filled Question & Answer!',
                                      'Loaded template for $currentTopic.',
                                      snackPosition: SnackPosition.BOTTOM,
                                      backgroundColor: AppColors.secondary.withValues(alpha: 0.2),
                                      colorText: AppColors.secondary,
                                      duration: const Duration(seconds: 2),
                                    );
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: isMatch
                                          ? AppColors.secondary.withValues(alpha: isDark ? 0.22 : 0.12)
                                          : (isDark ? AppColors.surfaceDark : Colors.white),
                                      borderRadius: AppShapes.inputRadius,
                                      border: Border.all(
                                        color: isMatch
                                            ? AppColors.secondary
                                            : (isDark ? AppColors.borderDark : AppColors.border),
                                        width: isMatch ? 1.5 : 1,
                                      ),
                                    ),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Expanded(
                                              child: Text(
                                                sug.question,
                                                style: TextStyle(
                                                  fontSize: 13,
                                                  fontWeight: FontWeight.w700,
                                                  color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimary,
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 8),
                                            _buildDifficultyBadge(sug.difficulty),
                                          ],
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          sug.answer,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondary,
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.end,
                                          children: [
                                            Text(
                                              isMatch ? '✓ Applied' : 'Tap to use this question ➔',
                                              style: TextStyle(
                                                fontSize: 11,
                                                fontWeight: FontWeight.w700,
                                                color: isMatch ? AppColors.secondary : AppColors.primary,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            }),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 16),
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Difficulty Level',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: ['easy', 'medium', 'hard'].map((d) {
                        final isSelected = difficulty == d;
                        Color badgeBg;
                        Color badgeText;
                        if (d == 'easy') {
                          badgeBg = isSelected ? AppColors.success : (isDark ? const Color(0xFF064E3B) : AppColors.easyBadge);
                          badgeText = isSelected ? Colors.white : (isDark ? const Color(0xFFA7F3D0) : AppColors.easyBadgeText);
                        } else if (d == 'medium') {
                          badgeBg = isSelected ? AppColors.warning : (isDark ? const Color(0xFF78350F) : AppColors.mediumBadge);
                          badgeText = isSelected ? Colors.white : (isDark ? const Color(0xFFFDE68A) : AppColors.mediumBadgeText);
                        } else {
                          badgeBg = isSelected ? AppColors.error : (isDark ? const Color(0xFF7F1D1D) : AppColors.hardBadge);
                          badgeText = isSelected ? Colors.white : (isDark ? const Color(0xFFFECACA) : AppColors.hardBadgeText);
                        }

                        return Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            child: InkWell(
                              borderRadius: AppShapes.chipRadius,
                              onTap: () => setState(() => difficulty = d),
                              child: Container(
                                padding: const EdgeInsets.symmetric(vertical: 10),
                                decoration: BoxDecoration(
                                  color: badgeBg,
                                  borderRadius: AppShapes.chipRadius,
                                  border: Border.all(
                                    color: isSelected ? Colors.transparent : (isDark ? AppColors.borderDark : AppColors.border),
                                  ),
                                ),
                                child: Center(
                                  child: Text(
                                    d.isEmpty ? d : d[0].toUpperCase() + d.substring(1),
                                    style: TextStyle(
                                      color: badgeText,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 16),
                    Divider(color: isDark ? AppColors.borderDark : AppColors.divider),
                    InkWell(
                      borderRadius: AppShapes.inputRadius,
                      onTap: () => setState(() => isFavorite = !isFavorite),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Row(
                          children: [
                            Icon(
                              isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                              color: isFavorite ? AppColors.accent : (isDark ? AppColors.textSecondaryDark : AppColors.textSecondary),
                            ),
                            const SizedBox(width: 12),
                            Text(
                              'Mark as Favorite',
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                                color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimary,
                              ),
                            ),
                            const Spacer(),
                            Switch(
                              value: isFavorite,
                              activeThumbColor: AppColors.primary,
                              onChanged: (v) => setState(() => isFavorite = v),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              Obx(
                () => AppButton(
                  label: editing ? 'Save Changes' : 'Create Flashcard',
                  loading: ctrl.isLoading.value,
                  onPressed: () async {
                    if (!(_formKey.currentState?.validate() ?? false)) {
                      return;
                    }
                    final now = DateTime.now();
                    final catName = _categoryCtrl.text.trim().isEmpty
                        ? 'General'
                        : _categoryCtrl.text.trim();
                    final catId = catName.toLowerCase().replaceAll(' ', '_');
                    final topicName = _topicCtrl.text.trim();

                    if (editing) {
                      final old = Get.arguments as FlashcardModel;
                      final updated = FlashcardModel(
                        id: old.id,
                        question: _questionCtrl.text.trim(),
                        answer: _answerCtrl.text.trim(),
                        categoryId: catId,
                        categoryName: catName,
                        topic: topicName,
                        isFavorite: isFavorite,
                        difficulty: difficulty,
                        isRead: true,
                        reviewCount: old.reviewCount,
                        createdAt: old.createdAt,
                        updatedAt: now,
                      );
                      await ctrl.updateFlashcard(updated);
                    } else {
                      final newCard = FlashcardModel(
                        id: '',
                        question: _questionCtrl.text.trim(),
                        answer: _answerCtrl.text.trim(),
                        categoryId: catId,
                        categoryName: catName,
                        topic: topicName,
                        isFavorite: isFavorite,
                        difficulty: difficulty,
                        isRead: true,
                        reviewCount: 1,
                        createdAt: now,
                        updatedAt: now,
                      );
                      await ctrl.addFlashcard(newCard);
                    }
                    Get.back();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDifficultyBadge(String difficulty) {
    Color bg;
    Color fg;
    final d = difficulty.toLowerCase();
    if (d == 'easy') {
      bg = AppColors.easyBadge;
      fg = AppColors.easyBadgeText;
    } else if (d == 'medium') {
      bg = AppColors.mediumBadge;
      fg = AppColors.mediumBadgeText;
    } else {
      bg = AppColors.hardBadge;
      fg = AppColors.hardBadgeText;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(color: bg, borderRadius: AppShapes.chipRadius),
      child: Text(
        d.isEmpty ? d : d[0].toUpperCase() + d.substring(1),
        style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: fg),
      ),
    );
  }
}
