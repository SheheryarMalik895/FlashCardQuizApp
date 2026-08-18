import 'package:flutter_test/flutter_test.dart';
import 'package:flashcardquiz/data/data_sources/predefined_flashcards_data.dart';

void main() {
  group('PredefinedFlashcardsData Tests', () {
    test('contains all 7 required predefined categories', () {
      final expectedCategories = [
        'AI',
        'Web Dev',
        'Algorithms',
        'Programming',
        'Database',
        'Dart',
        'General',
      ];

      final cards = PredefinedFlashcardsData.allPredefinedCards;
      expect(cards.isNotEmpty, true);

      final categoryNames = cards.map((c) => c.categoryName).toSet();

      for (final expected in expectedCategories) {
        expect(
          categoryNames.contains(expected),
          true,
          reason: 'Missing category: $expected',
        );
      }
    });

    test('each category has valid questions, answers, topic, and difficulty', () {
      final cards = PredefinedFlashcardsData.allPredefinedCards;

      for (final card in cards) {
        expect(card.id.isNotEmpty, true);
        expect(card.question.isNotEmpty, true);
        expect(card.answer.isNotEmpty, true);
        expect(card.categoryName.isNotEmpty, true);
        expect(card.topic.isNotEmpty, true);
        expect(['easy', 'medium', 'hard'].contains(card.difficulty.toLowerCase()), true);
      }
    });

    test('getSuggestedTopicsForCategory returns relevant topics', () {
      final aiTopics = PredefinedFlashcardsData.getSuggestedTopicsForCategory('AI');
      expect(aiTopics.contains('Machine Learning'), true);
      expect(aiTopics.contains('NLP & LLMs'), true);

      final dartTopics = PredefinedFlashcardsData.getSuggestedTopicsForCategory('Dart');
      expect(dartTopics.contains('Null Safety'), true);
      expect(dartTopics.contains('Async & Streams'), true);
    });

    test('getCategoryIcon and getCategoryColor return distinct values', () {
      final aiIcon = PredefinedFlashcardsData.getCategoryIcon('AI');
      final aiColor = PredefinedFlashcardsData.getCategoryColor('AI');

      expect(aiIcon, isNotNull);
      expect(aiColor, isNotNull);

      final webIcon = PredefinedFlashcardsData.getCategoryIcon('Web Dev');
      final webColor = PredefinedFlashcardsData.getCategoryColor('Web Dev');

      expect(webIcon, isNotNull);
      expect(webColor, isNotNull);
      expect(aiColor != webColor, true);
    });

    test('getSuggestedQuestionsForTopic returns rich question suggestions', () {
      final gitSuggestions = PredefinedFlashcardsData.getSuggestedQuestionsForTopic('Git & Version Control');
      expect(gitSuggestions.isNotEmpty, true);
      expect(gitSuggestions.any((s) => s.question.contains('git merge')), true);
      expect(gitSuggestions.first.answer.isNotEmpty, true);
      expect(['easy', 'medium', 'hard'].contains(gitSuggestions.first.difficulty.toLowerCase()), true);

      final nullSafetySuggestions = PredefinedFlashcardsData.getSuggestedQuestionsForTopic('Null Safety');
      expect(nullSafetySuggestions.isNotEmpty, true);
      expect(nullSafetySuggestions.any((s) => s.question.contains('Null Safety')), true);

      final mlSuggestions = PredefinedFlashcardsData.getSuggestedQuestionsForTopic('Machine Learning');
      expect(mlSuggestions.isNotEmpty, true);
      expect(mlSuggestions.any((s) => s.question.contains('Supervised')), true);
    });
  });
}
