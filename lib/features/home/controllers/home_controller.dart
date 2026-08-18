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
  final RxList<FlashcardModel> _userCards = <FlashcardModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxInt streakDays = 7.obs;
  final RxString userCustomName = ''.obs;

  HomeController(this._repo);

  @override
  void onInit() {
    super.onInit();
    _loadInitialCards();
    _listenToFlashcards();
  }

  void _loadInitialCards() {
    _rebuildFlashcardsList();
  }

  void _listenToFlashcards() {
    final authRepo = Get.isRegistered<AuthRepository>()
        ? Get.find<AuthRepository>()
        : null;
    final user = authRepo?.currentUser;
    if (user != null) {
      _repo.recordActiveSession(user.uid);
      _repo.seedPredefinedCardsIfEmpty(user.uid).then((_) {
        _repo.updateAllCardsTimestampsToToday(user.uid);
      });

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
          .streamUserFlashcards(user.uid)
          .listen(
            (list) {
              _userCards.assignAll(list);
              _rebuildFlashcardsList();
              _repo.updateUserAggregateStats(user.uid);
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
    _rebuildFlashcardsList();
  }

  void _rebuildFlashcardsList() {
    if (_userCards.isNotEmpty) {
      allFlashcards.assignAll(_userCards);
    } else {
      allFlashcards.assignAll(PredefinedFlashcardsData.allPredefinedCards);
    }
  }

  void changeTab(int idx) => tabIndex.value = idx;

  void openTotalCards() {
    if (!Get.isRegistered<FlashcardController>()) {
      Get.lazyPut<FlashcardController>(() => FlashcardController(Get.find()));
    }
    final fctrl = Get.find<FlashcardController>();
    fctrl.selectedCategory.value = 'All';
    fctrl.selectedDifficulty.value = 'All';
    fctrl.onlyFavorites.value = false;
    fctrl.currentIndex.value = 0;
    changeTab(1);
  }

  void openMasteredCards() {
    if (!Get.isRegistered<FlashcardController>()) {
      Get.lazyPut<FlashcardController>(() => FlashcardController(Get.find()));
    }
    final fctrl = Get.find<FlashcardController>();
    fctrl.filterByMastered();
    changeTab(1);
  }

  void openLearningCards() {
    if (!Get.isRegistered<FlashcardController>()) {
      Get.lazyPut<FlashcardController>(() => FlashcardController(Get.find()));
    }
    final fctrl = Get.find<FlashcardController>();
    fctrl.filterByLearning();
    changeTab(1);
  }

  void openFavoriteCards() {
    changeTab(3);
  }

  void openCategory(String categoryName) {
    if (!Get.isRegistered<FlashcardController>()) {
      Get.lazyPut<FlashcardController>(() => FlashcardController(Get.find()));
    }
    final flashcardCtrl = Get.find<FlashcardController>();
    flashcardCtrl.selectCategory(categoryName);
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

  Future<void> toggleFavorite(FlashcardModel card) async {
    final idx = allFlashcards.indexWhere((c) => c.id == card.id);
    final updated = FlashcardModel(
      id: card.id,
      question: card.question,
      answer: card.answer,
      categoryId: card.categoryId,
      categoryName: card.categoryName,
      topic: card.topic,
      isFavorite: !card.isFavorite,
      difficulty: card.difficulty,
      createdAt: card.createdAt,
      updatedAt: DateTime.now(),
    );

    if (idx != -1) {
      allFlashcards[idx] = updated;
    }

    if (Get.isRegistered<FlashcardController>()) {
      final fctrl = Get.find<FlashcardController>();
      final fidx = fctrl.flashcards.indexWhere((c) => c.id == card.id);
      if (fidx != -1) {
        fctrl.flashcards[fidx] = updated;
      }
    }

    if (Get.isRegistered<AuthRepository>()) {
      final authRepo = Get.find<AuthRepository>();
      final user = authRepo.currentUser;
      if (user != null) {
        try {
          await _repo.updateFlashcard(user.uid, updated);
        } catch (_) {}
      }
    }
  }

  @override
  void onClose() {
    _sub?.cancel();
    _profileSub?.cancel();
    super.onClose();
  }
}
