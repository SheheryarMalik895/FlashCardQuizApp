import 'dart:io';

import 'package:flashcardquiz/app/routes/app_pages.dart';
import 'package:flashcardquiz/app/routes/app_routes.dart';
import 'package:flashcardquiz/app/theme/app_colors.dart';
import 'package:flashcardquiz/app/theme/app_theme.dart';
import 'package:flashcardquiz/core/services/settings_service.dart';
import 'package:flashcardquiz/data/models/flashcard_model.dart';
import 'package:flashcardquiz/data/providers/firestore_provider.dart';
import 'package:flashcardquiz/data/repositories/flashcard_repository.dart';
import 'package:flashcardquiz/features/flashcards/controllers/flashcard_controller.dart';
import 'package:flashcardquiz/features/flashcards/views/add_edit_flashcard_view.dart';
import 'package:flashcardquiz/features/home/controllers/home_controller.dart';
import 'package:flashcardquiz/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class _DeckRepository extends FlashcardRepository {
  _DeckRepository(this.snapshots, {this.seeded = false}) : super(FirestoreProvider());

  final List<List<FlashcardModel>> snapshots;
  final bool seeded;

  @override
  Stream<List<FlashcardModel>> streamUserFlashcards(String userId) =>
      Stream.fromIterable(snapshots);

  @override
  Future<bool> isDeckSeeded(String userId) async => seeded;
}

FlashcardModel _card(String id, {bool isRead = false, String difficulty = 'medium'}) {
  final created = DateTime(2025, 3, 1);
  return FlashcardModel(
    id: id,
    question: 'Question $id',
    answer: 'Answer $id',
    categoryId: 'dart',
    categoryName: 'Dart',
    isFavorite: false,
    difficulty: difficulty,
    isRead: isRead,
    reviewCount: isRead ? 3 : 0,
    createdAt: created,
    updatedAt: created,
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    final dir = Directory.systemTemp.createTempSync('flashcard_test').path;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/path_provider'),
          (_) async => dir,
        );
    await GetStorage.init();

    // The default test font is much wider than a phone font and would report
    // overflows that never happen on a device.
    final fonts = '${Platform.environment['FLUTTER_ROOT']}/bin/cache/artifacts/material_fonts';
    for (final family in ['Inter', 'Roboto']) {
      final loader = FontLoader(family);
      for (final weight in ['Regular', 'Medium', 'Bold', 'Black']) {
        final bytes = File('$fonts/Roboto-$weight.ttf').readAsBytesSync();
        loader.addFont(Future.value(ByteData.sublistView(bytes)));
      }
      await loader.load();
    }
  });

  group('study logic', () {
    late HomeController home;
    late FlashcardController cards;

    setUp(() {
      Get.reset();
      final repo = _DeckRepository(const []);
      home = Get.put(HomeController(repo));
      cards = Get.put(FlashcardController(repo));
      final deck = [_card('a'), _card('b'), _card('c', isRead: true, difficulty: 'easy')];
      cards.flashcards.assignAll(deck);
      home.allFlashcards.assignAll(deck);
    });

    test('favoriting from home keeps the study progress', () async {
      await home.toggleFavorite(home.allFlashcards.last);

      for (final list in [home.allFlashcards, cards.flashcards]) {
        final card = list.firstWhere((c) => c.id == 'c');
        expect(card.isFavorite, isTrue);
        expect(card.isRead, isTrue);
        expect(card.reviewCount, 3);
      }
      expect(home.masteredCards, 1);
    });

    test('revealing an answer in the New filter stays on the same card', () {
      cards.filterByNew();
      cards.toggleShowAnswer();

      expect(cards.currentCard!.id, 'a');
      expect(cards.showAnswer.value, isTrue);

      cards.nextCard();
      expect(cards.currentCard!.id, 'b');
      expect(cards.showAnswer.value, isFalse);
      expect(cards.filteredFlashcards.map((c) => c.id), ['b']);
    });

    test('opening all cards clears every previous filter', () {
      cards.filterByMastered();
      cards.searchController.text = 'zzz';
      cards.search('zzz');
      expect(cards.filteredFlashcards, isEmpty);

      home.openTotalCards();
      expect(cards.hasActiveFilters, isFalse);
      expect(cards.searchController.text, isEmpty);
      expect(cards.filteredFlashcards, hasLength(3));
    });

    test('a selected category can be cleared again', () {
      cards.toggleCategory('AI');
      expect(cards.filteredFlashcards, isEmpty);
      cards.toggleCategory('AI');
      expect(cards.filteredFlashcards, hasLength(3));
    });

    test('only cards studied today count towards the daily goal', () async {
      expect(home.cardsReviewedToday, 0);
      cards.toggleShowAnswer();
      expect(home.cardsReviewedToday, 1);
      await cards.toggleFavorite(cards.flashcards.last);
      expect(home.cardsReviewedToday, 1);
    });

    test('adding a card before the deck has synced keeps the other cards', () async {
      await cards.addFlashcard(_card('new'));
      expect(cards.flashcards, hasLength(4));
    });
  });

  group('deck stream', () {
    test('shows starter cards until the deck exists', () async {
      final repo = _DeckRepository([const [], [_card('a')]]);
      final decks = await repo.streamUserDeck('u').toList();
      expect(decks.first.length, greaterThan(1));
      expect(decks.last.map((c) => c.id), ['a']);
    });

    test('deleted cards do not come back', () async {
      final sameSession = _DeckRepository([[_card('a')], const []]);
      expect((await sameSession.streamUserDeck('u').toList()).last, isEmpty);

      final nextSession = _DeckRepository([const []], seeded: true);
      expect((await nextSession.streamUserDeck('u').toList()).last, isEmpty);
    });
  });

  group('screens', () {
    Future<void> pumpHome(WidgetTester tester, {ThemeMode mode = ThemeMode.light}) async {
      tester.view.physicalSize = const Size(1080, 2408);
      tester.view.devicePixelRatio = 2.75;
      addTearDown(tester.view.reset);
      Get.reset();
      Get.put<FlashcardRepository>(_DeckRepository(const []), permanent: true);
      Get.put(SettingsService(), permanent: true);
      await tester.pumpWidget(
        GetMaterialApp(
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: mode,
          initialRoute: AppRoutes.home,
          getPages: AppPages.pages,
        ),
      );
      await tester.pumpAndSettle();
    }

    testWidgets('saving a card closes the form once, and the Cards tab still opens', (
      tester,
    ) async {
      await pumpHome(tester);
      await tester.tap(find.byTooltip('Add Flashcard'));
      await tester.pumpAndSettle();
      expect(find.byType(AddEditFlashcardView), findsOneWidget);

      await tester.enterText(find.byType(TextFormField).at(0), 'My question');
      await tester.enterText(find.byType(TextFormField).at(1), 'My answer');
      await tester.ensureVisible(find.text('Create Flashcard'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Create Flashcard'));
      await tester.pumpAndSettle();

      expect(find.byType(AddEditFlashcardView), findsNothing);
      expect(find.text('Flashcard Created!'), findsOneWidget);

      await tester.tap(find.text('Cards'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.text('My question'), findsOneWidget);
    });

    testWidgets('status bar icons are visible on splash and onboarding', (tester) async {
      Get.reset();
      GetStorage().write('is_dark_mode', false);
      await tester.pumpWidget(const MyApp(firebaseInitialized: false));
      await tester.pump();
      expect(find.text('Learn. Practice. Remember.'), findsOneWidget);
      expect(SystemChrome.latestStyle?.statusBarIconBrightness, Brightness.light);
      expect(SystemChrome.latestStyle?.statusBarColor, Colors.transparent);

      await tester.pump(const Duration(seconds: 5));
      await tester.pumpAndSettle();
      expect(find.text('Learn. Practice. Remember.'), findsNothing);
      expect(SystemChrome.latestStyle?.statusBarIconBrightness, Brightness.dark);
    });

    testWidgets('the selected filter is readable in dark mode', (tester) async {
      await pumpHome(tester, mode: ThemeMode.dark);
      await tester.tap(find.text('Cards'));
      await tester.pumpAndSettle();
      final chip = find.widgetWithText(ChoiceChip, 'All');
      final text = tester
          .widget<RichText>(find.descendant(of: chip, matching: find.byType(RichText)).last)
          .text
          .style!
          .color!;
      final fill = Color.alphaBlend(
        tester.widget<ChoiceChip>(chip).selectedColor!,
        AppColors.backgroundDark,
      );
      for (final color in [text, AppColors.secondaryText(true)]) {
        final contrast = (color.computeLuminance() + 0.05) / (fill.computeLuminance() + 0.05);
        expect(contrast, greaterThan(4.5));
      }
    });

    testWidgets('every tab renders in light and dark mode', (tester) async {
      for (final mode in [ThemeMode.light, ThemeMode.dark]) {
        await pumpHome(tester, mode: mode);
        for (final tab in ['Cards', 'Topics', 'Saved', 'Settings', 'Home']) {
          await tester.tap(find.text(tab).last);
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull, reason: '$tab in $mode');
        }
        await tester.pumpWidget(const SizedBox());
      }
    });

    testWidgets('picking a theme closes the sheet and recolors the app', (tester) async {
      addTearDown(
        () => AppColors.applyAccent(
          primary: SettingsService.availableThemes.first.primary,
          primaryDark: SettingsService.availableThemes.first.primaryDark,
        ),
      );
      await pumpHome(tester);
      await tester.tap(find.text('Settings'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Theme'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Rose Pink'));
      await tester.pumpAndSettle();

      expect(find.text('Select Theme Color'), findsNothing);
      expect(AppColors.primary, const Color(0xFFEC4899));
    });
  });
}
