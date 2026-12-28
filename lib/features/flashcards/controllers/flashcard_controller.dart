import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/services/auth_service.dart';
import '../../../core/services/sound_service.dart';
import '../../../core/utils/app_snackbar.dart';
import '../../../data/data_sources/predefined_flashcards_data.dart';
import '../../../data/models/flashcard_model.dart';
import '../../../data/repositories/auth_repository.dart';
import '../../../data/repositories/flashcard_repository.dart';
import '../../home/controllers/home_controller.dart';

class FlashcardController extends GetxController {
  final FlashcardRepository _repo;
  StreamSubscription? _sub;

  final TextEditingController searchController = TextEditingController();

  final RxList<FlashcardModel> flashcards = <FlashcardModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxString searchQuery = ''.obs;
  final RxString selectedCategory = 'All'.obs;
  final RxString selectedDifficulty = 'All'.obs;
  final RxString statusFilter = 'All'.obs; // 'All', 'New', 'Learning', 'Mastered'
  final RxBool onlyFavorites = false.obs;
  final RxInt currentIndex = 0.obs;
  final RxBool showAnswer = false.obs;
  final RxString viewMode = 'card'.obs; // 'card' or 'list'

  /// The card whose answer is open. It stays in [filteredFlashcards] even when
  /// reading or rating it means it no longer matches the active filter.
  final RxString _revealedCardId = ''.obs;

  FlashcardController(this._repo);

  @override
  void onInit() {
    super.onInit();
    flashcards.assignAll(PredefinedFlashcardsData.allPredefinedCards);
    _listenToUserCards();
  }

  void _listenToUserCards() {
    final uid = _currentUserId;
    if (uid == null) return;

    isLoading.value = true;
    _sub = _repo.streamUserDeck(uid).listen(
      (list) {
        flashcards.assignAll(list);
        _clampIndex();
        isLoading.value = false;
      },
      onError: (e) {
        debugPrint('Error streaming flashcards: $e');
        isLoading.value = false;
      },
    );
  }

  // ================= Filters =================
  void _applyFilters({
    String category = 'All',
    String difficulty = 'All',
    String status = 'All',
    bool favorites = false,
  }) {
    selectedCategory.value = category;
    selectedDifficulty.value = difficulty;
    statusFilter.value = status;
    onlyFavorites.value = favorites;
    searchQuery.value = '';
    searchController.clear();
    _resetPosition();
  }

  void clearFilters() => _applyFilters();
  void selectCategory(String category) => _applyFilters(category: category);
  void filterByDifficulty(String diff) => _applyFilters(difficulty: diff);
  void filterByLearning() => _applyFilters(status: 'Learning');
  void filterByMastered() => _applyFilters(status: 'Mastered');
  void filterByNew() => _applyFilters(status: 'New');
  void filterByFavorites() => _applyFilters(favorites: true);

  bool get hasActiveFilters =>
      selectedCategory.value != 'All' ||
      selectedDifficulty.value != 'All' ||
      statusFilter.value != 'All' ||
      onlyFavorites.value ||
      searchQuery.value.trim().isNotEmpty;

  /// Selects [category] on top of the other filters, or clears it if it is
  /// already selected.
  void toggleCategory(String category) {
    final isSelected =
        selectedCategory.value.toLowerCase() == category.toLowerCase();
    selectedCategory.value = isSelected ? 'All' : category;
    _resetPosition();
  }

  void search(String query) {
    searchQuery.value = query;
    _resetPosition();
  }

  void clearSearch() {
    searchController.clear();
    search('');
  }

  void _resetPosition() {
    currentIndex.value = 0;
    _hideAnswer();
  }

  void _hideAnswer() {
    showAnswer.value = false;
    _revealedCardId.value = '';
  }

  void _clampIndex() {
    final count = filteredFlashcards.length;
    if (currentIndex.value >= count) {
      currentIndex.value = count == 0 ? 0 : count - 1;
    }
  }

  List<String> get availableCategories {
    final List<String> cats = [
      'All',
      PredefinedFlashcardsData.catAi,
      PredefinedFlashcardsData.catWebDev,
      PredefinedFlashcardsData.catAlgorithms,
      PredefinedFlashcardsData.catProgramming,
      PredefinedFlashcardsData.catDatabase,
      PredefinedFlashcardsData.catDart,
      PredefinedFlashcardsData.catGeneral,
    ];

    for (final c in flashcards) {
      final name = c.categoryName.trim();
      if (name.isNotEmpty && !cats.any((cat) => cat.toLowerCase() == name.toLowerCase())) {
        cats.add(name);
      }
    }
    return cats;
  }

  List<FlashcardModel> get filteredFlashcards => flashcards.where(_matches).toList();

  bool _matches(FlashcardModel card) {
    if (card.id == _revealedCardId.value) return true;
    if (onlyFavorites.value && !card.isFavorite) return false;

    final difficulty = card.difficulty.toLowerCase();
    switch (statusFilter.value) {
      case 'New':
        if (card.isRead) return false;
      case 'Learning':
        if (!card.isRead || difficulty == 'easy' || difficulty == 'hard') return false;
      case 'Mastered':
        if (!card.isRead || difficulty != 'easy') return false;
    }

    if (selectedCategory.value != 'All' &&
        card.categoryName.toLowerCase() != selectedCategory.value.toLowerCase()) {
      return false;
    }
    if (selectedDifficulty.value != 'All' &&
        difficulty != selectedDifficulty.value.toLowerCase()) {
      return false;
    }

    final q = searchQuery.value.trim().toLowerCase();
    return q.isEmpty ||
        card.question.toLowerCase().contains(q) ||
        card.answer.toLowerCase().contains(q) ||
        card.categoryName.toLowerCase().contains(q) ||
        card.topic.toLowerCase().contains(q);
  }

  // ================= Study navigation =================
  FlashcardModel? get currentCard {
    final list = filteredFlashcards;
    if (list.isEmpty) return null;
    return list[currentIndex.value.clamp(0, list.length - 1)];
  }

  void toggleShowAnswer() {
    if (showAnswer.value) {
      _hideAnswer();
      _clampIndex();
      return;
    }
    final card = currentCard;
    if (card == null) return;
    _revealedCardId.value = card.id;
    showAnswer.value = true;
    SoundService.playFlip();
    markCardAsRead(card);
  }

  void nextCard() => _moveBy(1);
  void prevCard() => _moveBy(-1);

  void _moveBy(int step) {
    final list = filteredFlashcards;
    if (list.isEmpty) return;
    final from = currentIndex.value.clamp(0, list.length - 1);
    final targetId = list[(from + step + list.length) % list.length].id;
    _hideAnswer();
    // Hiding the answer can drop the previous card from the filtered list, so
    // look the target up again instead of trusting its old position.
    final index = filteredFlashcards.indexWhere((c) => c.id == targetId);
    currentIndex.value = index == -1 ? 0 : index;
  }

  void setCardIndex(int index) {
    if (index >= 0 && index < filteredFlashcards.length) {
      currentIndex.value = index;
      _hideAnswer();
    }
  }

  void toggleViewMode() {
    viewMode.value = viewMode.value == 'card' ? 'list' : 'card';
    _hideAnswer();
    _clampIndex();
  }

  // ================= Card changes =================
  void _syncCardInLocalState(FlashcardModel updated) {
    final idx = flashcards.indexWhere((c) => c.id == updated.id);
    if (idx != -1) {
      flashcards[idx] = updated;
    }
    if (Get.isRegistered<HomeController>()) {
      final homeCards = Get.find<HomeController>().allFlashcards;
      final hidx = homeCards.indexWhere((c) => c.id == updated.id);
      if (hidx != -1) {
        homeCards[hidx] = updated;
      }
    }
  }

  Future<void> markCardAsRead(FlashcardModel card) async {
    if (card.isRead) return;
    final now = DateTime.now();
    _syncCardInLocalState(card.copyWith(
      isRead: true,
      reviewCount: card.reviewCount + 1,
      lastReviewedAt: now,
      updatedAt: now,
    ));

    final uid = _currentUserId;
    if (uid != null) {
      _repo.markCardAsRead(uid, card.id).catchError((e) {
        debugPrint('Background Firestore markAsRead error: $e');
      });
    }
  }

  Future<void> rateCard(FlashcardModel card, String difficulty) async {
    final now = DateTime.now();
    final updated = card.copyWith(
      isRead: true,
      difficulty: difficulty,
      reviewCount: card.reviewCount + 1,
      lastReviewedAt: now,
      updatedAt: now,
    );
    _syncCardInLocalState(updated);
    _saveInBackground(updated);

    String label = 'Marked as Learning 📖';
    if (difficulty.toLowerCase() == 'easy') {
      label = 'Marked as Mastered ⭐';
      SoundService.playMastered();
    } else if (difficulty.toLowerCase() == 'hard') {
      label = 'Marked as Hard 🔥';
    }

    showAppSnackbar('Level Updated', label, duration: const Duration(milliseconds: 1200));
  }

  Future<void> toggleFavorite(FlashcardModel card) async {
    final updated = card.copyWith(
      isFavorite: !card.isFavorite,
      updatedAt: DateTime.now(),
    );
    _syncCardInLocalState(updated);
    _clampIndex();
    _saveInBackground(updated);

    showAppSnackbar(
      updated.isFavorite ? 'Saved to Favorites ❤️' : 'Removed from Favorites',
      updated.question,
      duration: const Duration(milliseconds: 1500),
    );
  }

  Future<void> addFlashcard(FlashcardModel card) async {
    final newCard = card.copyWith(
      id: card.id.isNotEmpty ? card.id : 'card_${DateTime.now().millisecondsSinceEpoch}',
      isRead: true,
      reviewCount: 1,
    );

    flashcards.insert(0, newCard);
    _resetPosition();

    if (Get.isRegistered<HomeController>()) {
      final homeCards = Get.find<HomeController>().allFlashcards;
      final existingIndex = homeCards.indexWhere((c) => c.id == newCard.id);
      if (existingIndex != -1) {
        homeCards[existingIndex] = newCard;
      } else {
        homeCards.insert(0, newCard);
      }
    }

    final uid = _currentUserId;
    if (uid != null) {
      _repo.createFlashcard(uid, newCard).catchError((e) {
        debugPrint('Background Firestore create error: $e');
      });
    }

    showAppSnackbar('Flashcard Created!', 'Added to your deck instantly.');
  }

  Future<void> updateFlashcard(FlashcardModel card, {bool showToast = true}) async {
    _syncCardInLocalState(card);
    _clampIndex();
    _saveInBackground(card);

    if (showToast) {
      showAppSnackbar('Success', 'Flashcard updated successfully');
    }
  }

  void _saveInBackground(FlashcardModel card) {
    final uid = _currentUserId;
    if (uid == null) return;
    _repo.updateFlashcard(uid, card).catchError((e) {
      debugPrint('Background Firestore update error: $e');
    });
  }

  Future<void> deleteFlashcard(String id) async {
    flashcards.removeWhere((c) => c.id == id);
    if (Get.isRegistered<HomeController>()) {
      Get.find<HomeController>().allFlashcards.removeWhere((c) => c.id == id);
    }
    _hideAnswer();
    _clampIndex();

    final uid = _currentUserId;
    if (uid != null) {
      _repo.deleteFlashcard(uid, id).catchError((e) {
        debugPrint('Background Firestore delete error: $e');
      });
    }

    showAppSnackbar('Deleted', 'Flashcard removed from library');
  }

  String? get _currentUserId {
    if (Get.isRegistered<AuthRepository>()) {
      final user = Get.find<AuthRepository>().currentUser;
      if (user?.uid != null) return user!.uid;
    }
    if (Get.isRegistered<AuthService>()) {
      final user = Get.find<AuthService>().user.value;
      if (user?.uid != null) return user!.uid;
    }
    return null;
  }

  @override
  void onClose() {
    _sub?.cancel();
    searchController.dispose();
    super.onClose();
  }
}
