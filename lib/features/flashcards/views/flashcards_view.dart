import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/routes/app_routes.dart';
import '../../../app/theme/app_colors.dart';
import '../../../core/constants/shapes.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/level_badge.dart';
import '../controllers/flashcard_controller.dart';

class FlashcardsView extends StatelessWidget {
  const FlashcardsView({super.key});

  @override
  Widget build(BuildContext context) {
    final FlashcardController ctrl = Get.find();
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Flashcards'),
        automaticallyImplyLeading: false,
        actions: [
          Obx(
            () => IconButton(
              tooltip: ctrl.viewMode.value == 'card'
                  ? 'Switch to List View'
                  : 'Switch to Card View',
              icon: Icon(
                ctrl.viewMode.value == 'card'
                    ? Icons.view_list_rounded
                    : Icons.style_rounded,
              ),
              onPressed: () => ctrl.toggleViewMode(),
            ),
          ),
          IconButton(
            tooltip: 'Add Flashcard',
            icon: const Icon(Icons.add_rounded),
            onPressed: () => Get.toNamed(AppRoutes.addFlashcard),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Obx(() {
        if (ctrl.isLoading.value && ctrl.flashcards.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        if (ctrl.flashcards.isEmpty) {
          return _buildEmptyState(context, isSearch: false);
        }

        final cards = ctrl.filteredFlashcards;

        return Column(
          children: [
            // Search and Filter Bar
            _buildSearchBarAndFilters(context, ctrl, isDark),

            // Content Area
            Expanded(
              child: cards.isEmpty
                  ? _buildEmptyState(context, isSearch: true)
                  : (ctrl.viewMode.value == 'card'
                        ? _buildCardStudyMode(context, ctrl, isDark)
                        : _buildListViewMode(context, ctrl, isDark)),
            ),
          ],
        );
      }),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        onPressed: () => Get.toNamed(AppRoutes.addFlashcard),
        icon: const Icon(Icons.add_rounded),
        label: const Text(
          'New Card',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
    );
  }

  Widget _buildSearchBarAndFilters(
    BuildContext context,
    FlashcardController ctrl,
    bool isDark,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        children: [
          // Search Input
          TextField(
            controller: ctrl.searchController,
            onChanged: ctrl.search,
            style: TextStyle(
              color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimary,
              fontSize: 14,
            ),
            decoration: InputDecoration(
              hintText: 'Search questions, answers, categories...',
              prefixIcon: const Icon(Icons.search_rounded, size: 20),
              suffixIcon: ctrl.searchQuery.value.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear_rounded, size: 18),
                      onPressed: ctrl.clearSearch,
                    )
                  : null,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
              isDense: true,
            ),
          ),
          const SizedBox(height: 10),

          // Status & Category Filter Chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                // Favorites filter chip
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    avatar: Icon(
                      ctrl.onlyFavorites.value
                          ? Icons.favorite_rounded
                          : Icons.favorite_border_rounded,
                      size: 16,
                      color: ctrl.onlyFavorites.value
                          ? AppColors.accent
                          : (isDark
                                ? AppColors.textSecondaryDark
                                : AppColors.textSecondary),
                    ),
                    label: const Text('Favorites'),
                    selected: ctrl.onlyFavorites.value,
                    selectedColor: AppColors.accent.withValues(
                      alpha: isDark ? 0.25 : 0.15,
                    ),
                    checkmarkColor: AppColors.accent,
                    onSelected: (val) =>
                        val ? ctrl.filterByFavorites() : ctrl.clearFilters(),
                  ),
                ),

                // Status chips
                ...['All', 'Learning', 'Mastered', 'New'].map((status) {
                  final isSelected = status == 'All'
                      ? !ctrl.hasActiveFilters
                      : ctrl.statusFilter.value == status;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(status),
                      selected: isSelected,
                      selectedColor: AppColors.primary.withValues(
                        alpha: isDark ? 0.25 : 0.15,
                      ),
                      onSelected: (val) {
                        if (!val || status == 'All') {
                          ctrl.clearFilters();
                        } else if (status == 'Learning') {
                          ctrl.filterByLearning();
                        } else if (status == 'Mastered') {
                          ctrl.filterByMastered();
                        } else {
                          ctrl.filterByNew();
                        }
                      },
                    ),
                  );
                }),

                // Category chips
                ...ctrl.availableCategories.where((c) => c != 'All').map((
                  category,
                ) {
                  final isSelected =
                      ctrl.selectedCategory.value.toLowerCase() ==
                      category.toLowerCase();
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(category),
                      selected: isSelected,
                      selectedColor: AppColors.primary.withValues(
                        alpha: isDark ? 0.25 : 0.15,
                      ),
                      onSelected: (_) => ctrl.toggleCategory(category),
                    ),
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Interactive Card Study Mode
  Widget _buildCardStudyMode(
    BuildContext context,
    FlashcardController ctrl,
    bool isDark,
  ) {
    final cards = ctrl.filteredFlashcards;
    final total = cards.length;
    final currentIdx = ctrl.currentIndex.value.clamp(0, total - 1);
    final card = cards[currentIdx];
    final isFlipped = ctrl.showAnswer.value;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Header progress row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(
                        alpha: isDark ? 0.22 : 0.12,
                      ),
                      borderRadius: AppShapes.pillRadius,
                    ),
                    child: Text(
                      'Card ${currentIdx + 1} of $total',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      IconButton(
                        tooltip: 'Edit Card',
                        icon: const Icon(Icons.edit_outlined, size: 20),
                        onPressed: () => Get.toNamed(
                          AppRoutes.editFlashcard,
                          arguments: card,
                        ),
                      ),
                      IconButton(
                        tooltip: 'Delete Card',
                        icon: const Icon(
                          Icons.delete_outline_rounded,
                          size: 20,
                          color: AppColors.error,
                        ),
                        onPressed: () => _confirmDelete(context, ctrl, card.id),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // Progress indicator line
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: (currentIdx + 1) / total,
                  backgroundColor: isDark
                      ? AppColors.borderDark
                      : AppColors.border,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    AppColors.primary,
                  ),
                  minHeight: 5,
                ),
              ),
              const SizedBox(height: 18),

              // The Main Flashcard (Interactive Flip Card)
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                transitionBuilder: (child, anim) {
                  return FadeTransition(opacity: anim, child: child);
                },
                child: AppCard(
                  key: ValueKey('${card.id}_$isFlipped'),
                  padding: const EdgeInsets.all(24),
                  child: Container(
                    constraints: const BoxConstraints(minHeight: 280),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Card Top metadata row
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Wrap(
                                spacing: 8,
                                runSpacing: 6,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: (isDark
                                          ? AppColors.surfaceVariantDark
                                          : AppColors.surfaceVariant),
                                      borderRadius: AppShapes.chipRadius,
                                    ),
                                    child: Text(
                                      card.categoryName,
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: isDark
                                            ? AppColors.textSecondaryDark
                                            : AppColors.textSecondary,
                                      ),
                                    ),
                                  ),
                                  if (card.topic.isNotEmpty)
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 3,
                                      ),
                                      decoration: BoxDecoration(
                                        color: AppColors.secondary.withValues(
                                          alpha: isDark ? 0.22 : 0.12,
                                        ),
                                        borderRadius: AppShapes.chipRadius,
                                      ),
                                      child: Text(
                                        card.topic,
                                        style: TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.secondaryText(isDark),
                                        ),
                                      ),
                                    ),
                                  LevelBadge(card: card),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            IconButton(
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(),
                              icon: Icon(
                                card.isFavorite
                                    ? Icons.favorite_rounded
                                    : Icons.favorite_border_rounded,
                                color: card.isFavorite
                                    ? AppColors.accent
                                    : (isDark
                                          ? AppColors.textSecondaryDark
                                          : AppColors.textSecondary),
                              ),
                              onPressed: () => ctrl.toggleFavorite(card),
                            ),
                          ],
                        ),

                        // Center content: Question or Answer
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 28),
                          child: Column(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: isFlipped
                                      ? AppColors.success.withValues(
                                          alpha: isDark ? 0.22 : 0.12,
                                        )
                                      : AppColors.primary.withValues(
                                          alpha: isDark ? 0.22 : 0.12,
                                        ),
                                  borderRadius: AppShapes.chipRadius,
                                ),
                                child: Text(
                                  isFlipped ? 'ANSWER' : 'QUESTION',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 0.8,
                                    color: isFlipped
                                        ? AppColors.success
                                        : AppColors.primary,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 16),
                              Text(
                                isFlipped ? card.answer : card.question,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                  color: isDark
                                      ? AppColors.textPrimaryDark
                                      : AppColors.textPrimary,
                                  height: 1.4,
                                ),
                              ),
                              if (isFlipped) ...[
                                const SizedBox(height: 24),
                                Text(
                                  'Rate your mastery:',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: isDark
                                        ? AppColors.textSecondaryDark
                                        : AppColors.textSecondary,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Wrap(
                                  spacing: 8,
                                  runSpacing: 8,
                                  alignment: WrapAlignment.center,
                                  children: [
                                    InkWell(
                                      onTap: () => ctrl.rateCard(card, 'hard'),
                                      borderRadius: BorderRadius.circular(10),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 14,
                                          vertical: 8,
                                        ),
                                        decoration: BoxDecoration(
                                          color:
                                              card.difficulty.toLowerCase() ==
                                                      'hard' &&
                                                  card.isRead
                                              ? AppColors.error.withValues(
                                                  alpha: isDark ? 0.35 : 0.2,
                                                )
                                              : (isDark
                                                    ? AppColors
                                                          .surfaceVariantDark
                                                    : AppColors.surfaceVariant),
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                          border: Border.all(
                                            color:
                                                card.difficulty.toLowerCase() ==
                                                        'hard' &&
                                                    card.isRead
                                                ? AppColors.error
                                                : (isDark
                                                      ? AppColors.borderDark
                                                      : AppColors.border),
                                          ),
                                        ),
                                        child: const Text(
                                          '🔥 Hard',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w700,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ),
                                    ),
                                    InkWell(
                                      onTap: () =>
                                          ctrl.rateCard(card, 'medium'),
                                      borderRadius: BorderRadius.circular(10),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 14,
                                          vertical: 8,
                                        ),
                                        decoration: BoxDecoration(
                                          color:
                                              card.difficulty.toLowerCase() ==
                                                      'medium' &&
                                                  card.isRead
                                              ? AppColors.warning.withValues(
                                                  alpha: isDark ? 0.35 : 0.2,
                                                )
                                              : (isDark
                                                    ? AppColors
                                                          .surfaceVariantDark
                                                    : AppColors.surfaceVariant),
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                          border: Border.all(
                                            color:
                                                card.difficulty.toLowerCase() ==
                                                        'medium' &&
                                                    card.isRead
                                                ? AppColors.warning
                                                : (isDark
                                                      ? AppColors.borderDark
                                                      : AppColors.border),
                                          ),
                                        ),
                                        child: const Text(
                                          '📖 Learning',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w700,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ),
                                    ),
                                    InkWell(
                                      onTap: () => ctrl.rateCard(card, 'easy'),
                                      borderRadius: BorderRadius.circular(10),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 14,
                                          vertical: 8,
                                        ),
                                        decoration: BoxDecoration(
                                          color:
                                              card.difficulty.toLowerCase() ==
                                                      'easy' &&
                                                  card.isRead
                                              ? AppColors.success.withValues(
                                                  alpha: isDark ? 0.35 : 0.2,
                                                )
                                              : (isDark
                                                    ? AppColors
                                                          .surfaceVariantDark
                                                    : AppColors.surfaceVariant),
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                          border: Border.all(
                                            color:
                                                card.difficulty.toLowerCase() ==
                                                        'easy' &&
                                                    card.isRead
                                                ? AppColors.success
                                                : (isDark
                                                      ? AppColors.borderDark
                                                      : AppColors.border),
                                          ),
                                        ),
                                        child: const Text(
                                          '⭐ Mastered',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w700,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ],
                          ),
                        ),

                        // Bottom Flip / Show Answer Action Button
                        Center(
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: isFlipped
                                  ? (isDark
                                        ? AppColors.surfaceVariantDark
                                        : AppColors.surfaceVariant)
                                  : AppColors.primary,
                              foregroundColor: isFlipped
                                  ? (isDark
                                        ? AppColors.textPrimaryDark
                                        : AppColors.textPrimary)
                                  : Colors.white,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 24,
                                vertical: 12,
                              ),
                              minimumSize: const Size(180, 46),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            onPressed: () => ctrl.toggleShowAnswer(),
                            icon: Icon(
                              isFlipped
                                  ? Icons.visibility_off_rounded
                                  : Icons.visibility_rounded,
                              size: 18,
                            ),
                            label: Text(
                              isFlipped ? 'Hide Answer' : 'Show Answer',
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Navigation Buttons: Previous and Next
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                      minimumSize: const Size(130, 48),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: currentIdx > 0 ? () => ctrl.prevCard() : null,
                    icon: const Icon(
                      Icons.arrow_back_ios_new_rounded,
                      size: 16,
                    ),
                    label: const Text(
                      'Previous',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                  OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                      minimumSize: const Size(130, 48),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: currentIdx < total - 1
                        ? () => ctrl.nextCard()
                        : null,
                    iconAlignment: IconAlignment.end,
                    icon: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
                    label: const Text(
                      'Next',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 88),
            ],
          ),
        ),
      ),
    );
  }

  // Deck / List View Mode
  Widget _buildListViewMode(
    BuildContext context,
    FlashcardController ctrl,
    bool isDark,
  ) {
    final cards = ctrl.filteredFlashcards;

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 80),
      itemCount: cards.length,
      itemBuilder: (context, index) {
        final card = cards[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: AppCard(
            onTap: () {
              ctrl.setCardIndex(index);
              ctrl.viewMode.value = 'card';
              ctrl.markCardAsRead(card);
            },
            padding: const EdgeInsets.all(14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(
                      alpha: isDark ? 0.22 : 0.10,
                    ),
                    borderRadius: AppShapes.inputRadius,
                  ),
                  child: Icon(
                    Icons.quiz_rounded,
                    color: AppColors.primary,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        card.question,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: isDark
                              ? AppColors.textPrimaryDark
                              : AppColors.textPrimary,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        card.answer,
                        style: TextStyle(
                          fontSize: 13,
                          color: isDark
                              ? AppColors.textSecondaryDark
                              : AppColors.textSecondary,
                          fontWeight: FontWeight.w400,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          LevelBadge(card: card),
                          Text(
                            card.categoryName,
                            style: TextStyle(
                              fontSize: 12,
                              color: isDark
                                  ? AppColors.textSecondaryDark
                                  : AppColors.textSecondary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          if (card.topic.isNotEmpty)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.secondary.withValues(
                                  alpha: isDark ? 0.22 : 0.12,
                                ),
                                borderRadius: AppShapes.chipRadius,
                              ),
                              child: Text(
                                card.topic,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.secondaryText(isDark),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: Icon(
                        card.isFavorite
                            ? Icons.favorite_rounded
                            : Icons.favorite_border_rounded,
                        color: card.isFavorite
                            ? AppColors.accent
                            : (isDark
                                  ? AppColors.textSecondaryDark
                                  : AppColors.textSecondary),
                        size: 20,
                      ),
                      onPressed: () => ctrl.toggleFavorite(card),
                    ),
                    IconButton(
                      icon: Icon(
                        Icons.edit_outlined,
                        color: isDark
                            ? AppColors.textSecondaryDark
                            : AppColors.textSecondary,
                        size: 20,
                      ),
                      onPressed: () =>
                          Get.toNamed(AppRoutes.editFlashcard, arguments: card),
                    ),
                    IconButton(
                      icon: const Icon(
                        Icons.delete_outline_rounded,
                        color: AppColors.error,
                        size: 20,
                      ),
                      onPressed: () => _confirmDelete(context, ctrl, card.id),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildEmptyState(BuildContext context, {required bool isSearch}) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(
                  alpha: isDark ? 0.22 : 0.12,
                ),
                shape: BoxShape.circle,
              ),
              child: Icon(
                isSearch ? Icons.search_off_rounded : Icons.style_outlined,
                color: AppColors.primary,
                size: 48,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              isSearch ? 'No matching flashcards' : 'No Flashcards Yet',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: isDark
                    ? AppColors.textPrimaryDark
                    : AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              isSearch
                  ? 'Try searching with different keywords or clear active filters.'
                  : 'Create your first flashcard to start practicing quizzes and mastering your deck.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: isDark
                    ? AppColors.textSecondaryDark
                    : AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: isSearch
                  ? Get.find<FlashcardController>().clearFilters
                  : () => Get.toNamed(AppRoutes.addFlashcard),
              icon: Icon(
                isSearch ? Icons.filter_alt_off_rounded : Icons.add_rounded,
              ),
              label: Text(
                isSearch ? 'Clear Filters' : 'Create Flashcard',
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _confirmDelete(
    BuildContext context,
    FlashcardController ctrl,
    String id,
  ) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete Flashcard?'),
        content: const Text(
          'Are you sure you want to delete this flashcard? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text(
              'Delete',
              style: TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
    if (confirm == true) {
      await ctrl.deleteFlashcard(id);
    }
  }
}
