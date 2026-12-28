import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:flutter/services.dart';

import 'package:flashcardquiz/data/models/flashcard_model.dart';
import 'package:flashcardquiz/data/providers/firestore_provider.dart';
import 'package:flashcardquiz/data/repositories/flashcard_repository.dart';
import 'package:flashcardquiz/features/flashcards/controllers/flashcard_controller.dart';
import 'package:flashcardquiz/features/home/controllers/home_controller.dart';

class MockFlashcardRepository extends FlashcardRepository {
  final List<FlashcardModel> _cards = [];

  MockFlashcardRepository() : super(FirestoreProvider());

  @override
  Future<void> createFlashcard(String userId, FlashcardModel card) async {
    _cards.add(card);
  }

  @override
  Future<void> updateFlashcard(String userId, FlashcardModel card) async {
    final idx = _cards.indexWhere((c) => c.id == card.id);
    if (idx != -1) {
      _cards[idx] = card;
    } else {
      _cards.add(card);
    }
  }

  @override
  Future<void> deleteFlashcard(String userId, String id) async {
    _cards.removeWhere((c) => c.id == id);
  }

  @override
  Stream<List<FlashcardModel>> streamUserFlashcards(String userId) {
    return Stream.value(_cards);
  }

  @override
  Stream<Map<String, dynamic>?> streamUserProfile(String userId) {
    return Stream.value({'streakDays': 7, 'displayName': 'Learner'});
  }

  @override
  Future<void> recordActiveSession(String userId) async {}

  @override
  Future<void> updateUserStats(String userId, Map<String, dynamic> data) async {}

  @override
  Future<void> seedPredefinedCardsIfEmpty(String userId) async {}

  @override
  Future<void> updateUserAggregateStats(
    String userId, {
    String action = 'updated',
    String? cardId,
  }) async {}
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    const channel = MethodChannel('plugins.flutter.io/path_provider');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (MethodCall methodCall) async => Directory.systemTemp.createTempSync('flashcard_test').path);
    await GetStorage.init();
  });

  group('Flashcard Fast Creation & Favorite Sync Tests', () {
    late FlashcardController flashcardController;
    late HomeController homeController;
    late MockFlashcardRepository repo;

    setUp(() async {
      Get.reset();
      repo = MockFlashcardRepository();
      Get.put<FlashcardRepository>(repo);

      homeController = HomeController(repo);
      Get.put<HomeController>(homeController);

      flashcardController = FlashcardController(repo);
      Get.put<FlashcardController>(flashcardController);
    });

    test('addFlashcard creates card instantly in 0ms and syncs with HomeController', () async {
      final initialTotal = homeController.totalCards;

      final card = FlashcardModel(
        id: 'fast_card_1',
        question: 'What is Fast UI?',
        answer: 'Immediate optimistic state update',
        categoryId: 'dart',
        categoryName: 'Dart',
        topic: 'Flutter',
        isFavorite: false,
        difficulty: 'easy',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      await flashcardController.addFlashcard(card);

      expect(flashcardController.flashcards.any((c) => c.id == 'fast_card_1'), true);
      expect(homeController.totalCards, initialTotal + 1);
      expect(homeController.allFlashcards.any((c) => c.id == 'fast_card_1'), true);
    });

    test('toggleFavorite toggles card in both FlashcardController and HomeController instantly', () async {
      final firstCard = flashcardController.flashcards.first;
      final initialFavState = firstCard.isFavorite;

      await flashcardController.toggleFavorite(firstCard);

      final updatedCard = flashcardController.flashcards.firstWhere((c) => c.id == firstCard.id);
      expect(updatedCard.isFavorite, !initialFavState);

      final homeUpdatedCard = homeController.allFlashcards.firstWhere((c) => c.id == firstCard.id);
      expect(homeUpdatedCard.isFavorite, !initialFavState);
    });

    test('deleteFlashcard removes card instantly and syncs with HomeController', () async {
      final card = FlashcardModel(
        id: 'del_card_1',
        question: 'What is Deletion?',
        answer: 'Removing a record from Firestore',
        categoryId: 'dart',
        categoryName: 'Dart',
        topic: 'Dart',
        isFavorite: false,
        difficulty: 'hard',
        isRead: true,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      await flashcardController.addFlashcard(card);
      expect(flashcardController.flashcards.any((c) => c.id == 'del_card_1'), true);
      expect(card.learningLevel, 'Hard');

      await flashcardController.deleteFlashcard('del_card_1');
      expect(flashcardController.flashcards.any((c) => c.id == 'del_card_1'), false);
      expect(homeController.allFlashcards.any((c) => c.id == 'del_card_1'), false);
    });
  });
}
