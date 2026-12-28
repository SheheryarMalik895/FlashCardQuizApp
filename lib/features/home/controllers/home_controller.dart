import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/data_sources/predefined_flashcards_data.dart';
import '../../../data/models/category_summary_model.dart';
import '../../../data/models/flashcard_model.dart';
import '../../../data/repositories/auth_repository.dart';
import '../../../data/repositories/flashcard_repository.dart';
import '../../flashcards/controllers/flashcard_controller.dart';

class HomeController extends GetxController {
  final FlashcardRepository _repo;
  StreamSubscription? _sub;
  StreamSubscription? _profileSub;

  final RxInt tabIndex = 0.obs;
  final RxList<FlashcardModel> allFlashcards = <FlashcardModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxInt streakDays = 1.obs;
  final RxString userCustomName = ''.obs;

  HomeController(this._repo);

  @override
  void onInit() {
    super.onInit();
    allFlashcards.assignAll(PredefinedFlashcardsData.allPredefinedCards);
    _listenToFlashcards();
  }

  void _listenToFlashcards() {
    final authRepo = Get.isRegistered<AuthRepository>()
        ? Get.find<AuthRepository>()
        : null;
    final user = authRepo?.currentUser;
    if (user != null) {
      _repo.recordActiveSession(user.uid);
      _repo.seedPredefinedCardsIfEmpty(user.uid);

      _profileSub = _repo.streamUserProfile(user.uid).listen((profile) {
        if (profile != null) {
          if (profile['streakDays'] is int) {
            streakDays.value = profile['streakDays'] as int;
          }
          if (profile['displayName'] is String && (profile['displayName'] as String).isNotEmpty) {
            userCustomName.value = profile['displayName'] as String;
          }
        }
      }, onError: (e) {
        debugPrint('Profile stream error in HomeController: $e');
      });

      _sub = _repo
          .streamUserDeck(user.uid)
          .listen(
            (list) {
              allFlashcards.assignAll(list);
              isLoading.value = false;
            },
            onError: (e) {
              debugPrint('Error streaming flashcards in HomeController: $e');
              isLoading.value = false;
            },
          );
    }
  }

  Future<void> refreshDashboard() async {
    final authRepo = Get.isRegistered<AuthRepository>()
        ? Get.find<AuthRepository>()
        : null;
    final user = authRepo?.currentUser;
    if (user != null) {
      await _repo.recordActiveSession(user.uid);
      await _repo.seedPredefinedCardsIfEmpty(user.uid);
      await _repo.updateUserAggregateStats(user.uid);
    }
  }

  void changeTab(int idx) => tabIndex.value = idx;

  FlashcardController get _flashcards => Get.isRegistered<FlashcardController>()
      ? Get.find<FlashcardController>()
      : Get.put(FlashcardController(_repo));

  void openTotalCards() {
    _flashcards.clearFilters();
    changeTab(1);
  }

  void startPractice() {
    _flashcards
      ..clearFilters()
      ..viewMode.value = 'card';
    changeTab(1);
  }

  void openMasteredCards() {
    _flashcards.filterByMastered();
    changeTab(1);
  }

  void openLearningCards() {
    _flashcards.filterByLearning();
    changeTab(1);
  }

  void openFavoriteCards() {
    changeTab(3);
  }

  void openCategory(String categoryName) {
    _flashcards.selectCategory(categoryName);
    changeTab(1);
  }

  String get userDisplayName {
    if (userCustomName.value.trim().isNotEmpty) {
      return userCustomName.value.trim();
    }
    final authRepo = Get.isRegistered<AuthRepository>()
        ? Get.find<AuthRepository>()
        : null;
    final user = authRepo?.currentUser;
    if (user != null && user.displayName != null && user.displayName!.trim().isNotEmpty) {
      return user.displayName!.trim();
    }
    if (user == null || user.email == null || user.email!.isEmpty) {
      return 'Learner';
    }
    final emailPrefix = user.email!.split('@').first;
    return emailPrefix.isEmpty
        ? emailPrefix
        : emailPrefix[0].toUpperCase() + emailPrefix.substring(1);
  }

  int get totalCards => allFlashcards.length;

  int get studiedCards => allFlashcards.where((c) => c.isRead).length;

  int get unstudiedCards => allFlashcards.where((c) => !c.isRead).length;

  int get masteredCards =>
      allFlashcards.where((c) => c.isRead && c.difficulty.toLowerCase() == 'easy').length;

  int get learningCards =>
      allFlashcards.where((c) => c.isRead && c.difficulty.toLowerCase() != 'easy' && c.difficulty.toLowerCase() != 'hard').length;

  int get hardCards =>
      allFlashcards.where((c) => c.isRead && c.difficulty.toLowerCase() == 'hard').length;

  int get favoriteCards => allFlashcards.where((c) => c.isFavorite).length;

  int get cardsReviewedToday {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return allFlashcards
        .where((c) => c.lastReviewedAt != null && !c.lastReviewedAt!.isBefore(today))
        .length;
  }

  double get overallMastery {
    if (totalCards == 0) return 0.0;
    return (masteredCards / totalCards).clamp(0.0, 1.0);
  }

  double get learningProgress {
    if (totalCards == 0) return 0.0;
    return (studiedCards / totalCards).clamp(0.0, 1.0);
  }

  List<CategorySummaryModel> get categories {
    final predefinedOrder = [
      PredefinedFlashcardsData.catAi,
      PredefinedFlashcardsData.catWebDev,
      PredefinedFlashcardsData.catAlgorithms,
      PredefinedFlashcardsData.catProgramming,
      PredefinedFlashcardsData.catDatabase,
      PredefinedFlashcardsData.catDart,
      PredefinedFlashcardsData.catGeneral,
    ];

    final Map<String, List<FlashcardModel>> grouped = {};
    for (final catName in predefinedOrder) {
      grouped[catName] = [];
    }

    for (final card in allFlashcards) {
      final key = card.categoryName.trim().isEmpty
          ? 'General'
          : card.categoryName.trim();
      grouped.putIfAbsent(key, () => []).add(card);
    }

    return grouped.entries.map((e) {
      final name = e.key;
      final total = e.value.length;
      final mastered = e.value
          .where((c) => c.isRead && c.difficulty.toLowerCase() == 'easy')
          .length;
      final color = PredefinedFlashcardsData.getCategoryColor(name);
      final icon = PredefinedFlashcardsData.getCategoryIcon(name);

      return CategorySummaryModel(
        id: name.toLowerCase().replaceAll(' ', '_'),
        name: name,
        cardCount: total,
        masteredCount: mastered,
        color: color,
        icon: icon,
      );
    }).toList();
  }

  List<FlashcardModel> get recentFlashcards {
    final list = List<FlashcardModel>.from(allFlashcards);
    list.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    return list.take(5).toList();
  }

  Future<void> toggleFavorite(FlashcardModel card) => _flashcards.toggleFavorite(card);

  @override
  void onClose() {
    _sub?.cancel();
    _profileSub?.cancel();
    super.onClose();
  }
}
