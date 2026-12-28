import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:flashcardquiz/core/services/settings_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    const channel = MethodChannel('plugins.flutter.io/path_provider');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
      return Directory.systemTemp.createTempSync('flashcard_test').path;
    });
    await GetStorage.init();
  });

  group('SettingsService Tests', () {
    late SettingsService settingsService;

    setUp(() async {
      Get.reset();
      await GetStorage().erase();
      settingsService = SettingsService();
      Get.put<SettingsService>(settingsService);
    });

    test('default settings are initialized properly', () {
      expect(settingsService.dailyGoal.value, 10);
      expect(settingsService.fontSize.value, 'M');
      expect(settingsService.fontScale.value, 1.0);
      expect(settingsService.soundEffects.value, true);
      expect(settingsService.selectedThemeName.value, 'Emerald Green');
    });

    test('daily goal increments and decrements by 5 with limits', () {
      settingsService.dailyGoal.value = 10;
      settingsService.incrementDailyGoal();
      expect(settingsService.dailyGoal.value, 15);

      settingsService.incrementDailyGoal();
      expect(settingsService.dailyGoal.value, 20);

      settingsService.decrementDailyGoal();
      expect(settingsService.dailyGoal.value, 15);

      // Decrement to minimum bound (5)
      settingsService.dailyGoal.value = 5;
      settingsService.decrementDailyGoal();
      expect(settingsService.dailyGoal.value, 5); // does not go below 5
    });

    test('font size updates scale accurately for S, M, L', () {
      settingsService.setFontSize('S');
      expect(settingsService.fontSize.value, 'S');
      expect(settingsService.fontScale.value, 0.88);

      settingsService.setFontSize('L');
      expect(settingsService.fontSize.value, 'L');
      expect(settingsService.fontScale.value, 1.16);

      settingsService.setFontSize('M');
      expect(settingsService.fontSize.value, 'M');
      expect(settingsService.fontScale.value, 1.0);
    });

    test('theme selection switches active theme and color', () {
      final indigo = SettingsService.availableThemes.firstWhere((t) => t.name == 'Indigo Blue');
      settingsService.setTheme(indigo);

      expect(settingsService.selectedThemeName.value, 'Indigo Blue');
      expect(settingsService.primaryColor.value, const Color(0xFF6366F1));
    });

    test('sound effects and quiz preferences update correctly', () {
      settingsService.toggleSoundEffects(false);
      expect(settingsService.soundEffects.value, false);

      settingsService.updateQuizPreferences(
        options: 5,
        timer: 30,
        format: 'Flip Card',
      );

      expect(settingsService.quizOptionsCount.value, 5);
      expect(settingsService.quizTimerSeconds.value, 30);
      expect(settingsService.quizFormat.value, 'Flip Card');
    });

    test('importRestoreData parses valid backup and throws on invalid JSON', () async {
      const validBackup = '''
      {
        "app": "FlashcardQuiz",
        "version": "1.0.0",
        "totalCards": 2,
        "flashcards": [
          {
            "id": "card_test_1",
            "question": "What is Flutter?",
            "answer": "A UI toolkit by Google",
            "categoryId": "dart",
            "categoryName": "Dart",
            "topic": "Flutter Widgets",
            "difficulty": "easy",
            "isFavorite": true
          },
          {
            "id": "card_test_2",
            "question": "What is Dart?",
            "answer": "A client-optimized language",
            "categoryId": "dart",
            "categoryName": "Dart",
            "topic": "Variables & Constants",
            "difficulty": "medium",
            "isFavorite": false
          }
        ]
      }
      ''';

      final count = await settingsService.importRestoreData(validBackup);
      expect(count, 2);

      // Invalid format throws
      expect(
        () => settingsService.importRestoreData('{"invalid": "data"}'),
        throwsFormatException,
      );
    });
  });
}
