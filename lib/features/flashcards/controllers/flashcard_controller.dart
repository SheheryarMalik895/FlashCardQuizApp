import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../../core/services/auth_service.dart';
import '../../../data/data_sources/predefined_flashcards_data.dart';
import '../../../data/models/flashcard_model.dart';
import '../../../data/repositories/auth_repository.dart';
import '../../../data/repositories/flashcard_repository.dart';
import '../../home/controllers/home_controller.dart';

class FlashcardController extends GetxController {
  final FlashcardRepository _repo;
  StreamSubscription? _sub;

  final RxList<FlashcardModel> flashcards = <FlashcardModel>[].obs;
  final RxList<FlashcardModel> _userCards = <FlashcardModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxString searchQuery = ''.obs;
  final RxString selectedCategory = 'All'.obs;
  final RxString selectedDifficulty = 'All'.obs;
  final RxString statusFilter = 'All'.obs; // 'All', 'New', 'Learning', 'Mastered'
  final RxBool onlyFavorites = false.obs;
  final RxInt currentIndex = 0.obs;
  final RxBool showAnswer = false.obs;
  final RxString viewMode = 'card'.obs; // 'card' or 'list'

  FlashcardController(this._repo);

  @override
  void onInit() {
    super.onInit();
    _loadInitialCards();
    _listenToUserCards();
  }

  void _loadInitialCards() {
    _rebuildFlashcardsList();
  }

  void _listenToUserCards() {
    final authRepo = Get.isRegistered<AuthRepository>() ? Get.find<AuthRepository>() : null;
    final user = authRepo?.currentUser;
    if (user != null) {
      isLoading.value = true;
      _sub = _repo.streamUserFlashcards(user.uid).listen(
        (list) {
          _userCards.assignAll(list);
          _rebuildFlashcardsList();
          isLoading.value = false;
        },
        onError: (_) {
          isLoading.value = false;
        },
      );
    }
  }

  void _rebuildFlashcardsList() {
    if (_userCards.isNotEmpty) {
      flashcards.assignAll(_userCards);
    } else {
      flashcards.assignAll(PredefinedFlashcardsData.allPredefinedCards);
    }

    if (currentIndex.value >= flashcards.length) {
      currentIndex.value = flashcards.isEmpty ? 0 : flashcards.length - 1;
    }
  }

  void selectCategory(String category) {
    selectedCategory.value = category;
    selectedDifficulty.value = 'All';
    statusFilter.value = 'All';
    onlyFavorites.value = false;
    searchQuery.value = '';
    currentIndex.value = 0;
    showAnswer.value = false;
  }

  void filterByDifficulty(String diff) {
    selectedDifficulty.value = diff;
    selectedCategory.value = 'All';
    statusFilter.value = 'All';
    onlyFavorites.value = false;
    searchQuery.value = '';
    currentIndex.value = 0;
    showAnswer.value = false;
  }

  void filterByLearning() {
    statusFilter.value = 'Learning';
    selectedDifficulty.value = 'All';
    selectedCategory.value = 'All';
    onlyFavorites.value = false;
    searchQuery.value = '';
    currentIndex.value = 0;
    showAnswer.value = false;
  }

  void filterByMastered() {
    statusFilter.value = 'Mastered';
    selectedDifficulty.value = 'All';
    selectedCategory.value = 'All';
    onlyFavorites.value = false;
    searchQuery.value = '';
    currentIndex.value = 0;
    showAnswer.value = false;
  }

  void filterByNew() {
    statusFilter.value = 'New';
    selectedDifficulty.value = 'All';
    selectedCategory.value = 'All';
    onlyFavorites.value = false;
    searchQuery.value = '';
    currentIndex.value = 0;
    showAnswer.value = false;
  }

  void filterByFavorites() {
    onlyFavorites.value = true;
    selectedDifficulty.value = 'All';
    selectedCategory.value = 'All';
    statusFilter.value = 'All';
    searchQuery.value = '';
    currentIndex.value = 0;
    showAnswer.value = false;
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

  List<FlashcardModel> get filteredFlashcards {
    return flashcards.where((card) {
      if (onlyFavorites.value && !card.isFavorite) {
        return false;
      }
      if (statusFilter.value == 'New' && card.isRead) {
        return false;
      }
      if (statusFilter.value == 'Learning' &&
          (!card.isRead ||
              card.difficulty.toLowerCase() == 'easy' ||
              card.difficulty.toLowerCase() == 'hard')) {
        return false;
      }
      if (statusFilter.value == 'Mastered' &&
          (!card.isRead || card.difficulty.toLowerCase() != 'easy')) {
        return false;
      }
      if (selectedCategory.value != 'All' &&
          card.categoryName.toLowerCase() != selectedCategory.value.toLowerCase()) {
        return false;
      }
      if (selectedDifficulty.value != 'All' &&
          card.difficulty.toLowerCase() != selectedDifficulty.value.toLowerCase()) {
        return false;
      }
      if (searchQuery.value.trim().isNotEmpty) {
        final q = searchQuery.value.trim().toLowerCase();
        final matchQ = card.question.toLowerCase().contains(q);
        final matchA = card.answer.toLowerCase().contains(q);
        final matchC = card.categoryName.toLowerCase().contains(q);
        final matchT = card.topic.toLowerCase().contains(q);
        if (!matchQ && !matchA && !matchC && !matchT) {
          return false;
        }
      }
      return true;
    }).toList();
  }

  FlashcardModel? get currentCard {
    final list = filteredFlashcards;
    if (list.isEmpty) return null;
    final index = currentIndex.value.clamp(0, list.length - 1);
    return list[index];
  }

  void toggleShowAnswer() {
    showAnswer.value = !showAnswer.value;
    if (showAnswer.value && currentCard != null) {
      markCardAsRead(currentCard!);
    }
  }

  void nextCard() {
    final list = filteredFlashcards;
    if (list.isEmpty) return;
    currentIndex.value = (currentIndex.value + 1) % list.length;
    showAnswer.value = false;
  }

  void prevCard() {
    final list = filteredFlashcards;
    if (list.isEmpty) return;
    currentIndex.value = (currentIndex.value - 1 + list.length) % list.length;
    showAnswer.value = false;
  }

  void setCardIndex(int index) {
    final list = filteredFlashcards;
    if (index >= 0 && index < list.length) {
      currentIndex.value = index;
      showAnswer.value = false;
    }
  }

  void toggleViewMode() {
    viewMode.value = viewMode.value == 'card' ? 'list' : 'card';
    showAnswer.value = false;
  }

  void _syncCardInLocalState(FlashcardModel updated) {
    final idx = flashcards.indexWhere((c) => c.id == updated.id);
    if (idx != -1) {
      flashcards[idx] = updated;
    }
    final uidx = _userCards.indexWhere((c) => c.id == updated.id);
    if (uidx != -1) {
      _userCards[uidx] = updated;
    } else {
      _userCards.add(updated);
    }
    if (Get.isRegistered<HomeController>()) {
      final homeCtrl = Get.find<HomeController>();
      final hidx = homeCtrl.allFlashcards.indexWhere((c) => c.id == updated.id);
      if (hidx != -1) {
        homeCtrl.allFlashcards[hidx] = updated;
      }
    }
  }

  Future<void> markCardAsRead(FlashcardModel card) async {
    if (card.isRead) return;
    final updated = card.copyWith(
      isRead: true,
      reviewCount: card.reviewCount + 1,
      updatedAt: DateTime.now(),
    );
    _syncCardInLocalState(updated);

    final uid = _currentUserId;
    if (uid != null) {
      _repo.markCardAsRead(uid, card.id).catchError((e) {
        debugPrint('Background Firestore markAsRead error: $e');
      });
    }
  }

  Future<void> rateCard(FlashcardModel card, String difficulty) async {
    final updated = card.copyWith(
      isRead: true,
      difficulty: difficulty,
      reviewCount: card.reviewCount + 1,
      updatedAt: DateTime.now(),
    );
    _syncCardInLocalState(updated);

    final uid = _currentUserId;
    if (uid != null) {
      _repo.updateFlashcard(uid, updated).catchError((e) {
        debugPrint('Background Firestore rateCard error: $e');
      });
    }

    String label = 'Marked as Learning 📖';
    if (difficulty.toLowerCase() == 'easy') {
      label = 'Marked as Mastered ⭐';
    } else if (difficulty.toLowerCase() == 'hard') {
      label = 'Marked as Hard 🔥';
    }

    _safeSnackbar('Level Updated', label, duration: const Duration(milliseconds: 1200));
  }

  Future<void> toggleFavorite(FlashcardModel card) async {
    final updated = card.copyWith(
      isFavorite: !card.isFavorite,
      updatedAt: DateTime.now(),
    );

    _syncCardInLocalState(updated);

    final authRepo = Get.isRegistered<AuthRepository>() ? Get.find<AuthRepository>() : null;
    final user = authRepo?.currentUser;
    if (user != null) {
      _repo.updateFlashcard(user.uid, updated).catchError((e) {
        debugPrint('Background Firestore favorite update error: $e');
      });
    }

    _safeSnackbar(
      updated.isFavorite ? 'Saved to Favorites ❤️' : 'Removed from Favorites',
      updated.question,
      duration: const Duration(milliseconds: 1500),
    );
  }

  Future<void> addFlashcard(FlashcardModel card) async {
    final finalId = card.id.isNotEmpty
        ? card.id
        : 'card_${DateTime.now().millisecondsSinceEpoch}';
    final newCard = FlashcardModel(
      id: finalId,
      question: card.question,
      answer: card.answer,
      categoryId: card.categoryId,
      categoryName: card.categoryName,
      topic: card.topic,
      isFavorite: card.isFavorite,
      difficulty: card.difficulty,
      isRead: true,
      reviewCount: 1,
      createdAt: card.createdAt,
      updatedAt: card.updatedAt,
    );

    // 1. Instant local insertion (0ms delay!)
    _userCards.insert(0, newCard);
    _rebuildFlashcardsList();

    // 2. Sync with HomeController
    if (Get.isRegistered<HomeController>()) {
      final homeCtrl = Get.find<HomeController>();
      final existingIndex = homeCtrl.allFlashcards.indexWhere((c) => c.id == finalId);
      if (existingIndex != -1) {
        homeCtrl.allFlashcards[existingIndex] = newCard;
      } else {
        homeCtrl.allFlashcards.insert(0, newCard);
      }
    }

    // 3. Background Firestore sync
    final uid = _currentUserId;
    if (uid != null) {
      _repo.createFlashcard(uid, newCard).catchError((e) {
        debugPrint('Background Firestore create error: $e');
      });
    }

    _safeSnackbar(
      'Flashcard Created!',
      'Added to your deck instantly.',
      duration: const Duration(seconds: 2),
    );
  }

  Future<void> updateFlashcard(FlashcardModel card, {bool showToast = true}) async {
    _syncCardInLocalState(card);

    // Background Firestore sync
    final uid = _currentUserId;
    if (uid != null) {
      _repo.updateFlashcard(uid, card).catchError((e) {
        debugPrint('Background Firestore update error: $e');
      });
    }

    if (showToast) {
      _safeSnackbar('Success', 'Flashcard updated successfully');
    }
  }

  Future<void> deleteFlashcard(String id) async {
    // 1. Instant local delete
    flashcards.removeWhere((c) => c.id == id);
    _userCards.removeWhere((c) => c.id == id);
    if (Get.isRegistered<HomeController>()) {
      Get.find<HomeController>().allFlashcards.removeWhere((c) => c.id == id);
    }

    if (currentIndex.value > 0) {
      currentIndex.value--;
    }
    showAnswer.value = false;

    // 2. Background Firestore sync
    final uid = _currentUserId;
    if (uid != null) {
      _repo.deleteFlashcard(uid, id).catchError((e) {
        debugPrint('Background Firestore delete error: $e');
      });
    }

    _safeSnackbar('Deleted', 'Flashcard removed from library');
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

  void _safeSnackbar(String title, String message, {Duration duration = const Duration(seconds: 2)}) {
    if (Get.context != null) {
      try {
        Get.snackbar(
          title,
          message,
          snackPosition: SnackPosition.BOTTOM,
          duration: duration,
        );
      } catch (_) {}
    }
  }

  @override
  void onClose() {
    _sub?.cancel();
    super.onClose();
  }
}
