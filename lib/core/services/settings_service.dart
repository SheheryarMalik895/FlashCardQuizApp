import 'dart:async';
import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_theme.dart';
import '../../data/models/flashcard_model.dart';
import '../../data/repositories/auth_repository.dart';
import '../../data/repositories/flashcard_repository.dart';
import '../../features/flashcards/controllers/flashcard_controller.dart';
import '../../features/home/controllers/home_controller.dart';
import '../utils/app_snackbar.dart';

class ThemeColorOption {
  final String name;
  final Color primary;
  final Color primaryDark;
  final Color secondary;

  const ThemeColorOption({
    required this.name,
    required this.primary,
    required this.primaryDark,
    required this.secondary,
  });
}

class SettingsService extends GetxService {
  late final GetStorage _box;
  StreamSubscription? _settingsSub;
  StreamSubscription? _authSub;

  // Appearance
  final RxBool isDarkMode = false.obs;
  final RxString selectedThemeName = 'Emerald Green'.obs;
  final Rx<Color> primaryColor = const Color(0xFF00C6A8).obs;
  final RxString fontSize = 'M'.obs; // 'S', 'M', 'L'
  final RxDouble fontScale = 1.0.obs;

  // Learning
  final RxInt dailyGoal = 10.obs;
  final RxBool soundEffects = true.obs;
  final RxString quizFormat = 'Multiple choice'.obs;
  final RxInt quizOptionsCount = 4.obs;
  final RxInt quizTimerSeconds = 15.obs;

  static const List<ThemeColorOption> availableThemes = [
    ThemeColorOption(
      name: 'Emerald Green',
      primary: Color(0xFF00C6A8),
      primaryDark: Color(0xFF00A89A),
      secondary: Color(0xFF00796B),
    ),
    ThemeColorOption(
      name: 'Indigo Blue',
      primary: Color(0xFF6366F1),
      primaryDark: Color(0xFF4F46E5),
      secondary: Color(0xFF4338CA),
    ),
    ThemeColorOption(
      name: 'Ocean Cyan',
      primary: Color(0xFF06B6D4),
      primaryDark: Color(0xFF0891B2),
      secondary: Color(0xFF0E7490),
    ),
    ThemeColorOption(
      name: 'Purple Violet',
      primary: Color(0xFF8B5CF6),
      primaryDark: Color(0xFF7C3AED),
      secondary: Color(0xFF6D28D9),
    ),
    ThemeColorOption(
      name: 'Sunset Amber',
      primary: Color(0xFFF59E0B),
      primaryDark: Color(0xFFD97706),
      secondary: Color(0xFFB45309),
    ),
    ThemeColorOption(
      name: 'Rose Pink',
      primary: Color(0xFFEC4899),
      primaryDark: Color(0xFFDB2777),
      secondary: Color(0xFFBE185D),
    ),
  ];

  @override
  void onInit() {
    super.onInit();
    _box = GetStorage();
    _loadSettings();
    _initFirebaseSync();
  }

  void _loadSettings() {
    isDarkMode.value = _box.read<bool>('is_dark_mode') ?? (Get.isPlatformDarkMode);
    selectedThemeName.value = _box.read<String>('selected_theme_name') ?? 'Emerald Green';
    _applyAccent();

    fontSize.value = _box.read<String>('font_size') ?? 'M';
    fontScale.value = _calcFontScale(fontSize.value);

    dailyGoal.value = _box.read<int>('daily_goal') ?? 10;
    soundEffects.value = _box.read<bool>('sound_effects') ?? true;
    quizFormat.value = _box.read<String>('quiz_format') ?? 'Multiple choice';
    quizOptionsCount.value = _box.read<int>('quiz_options_count') ?? 4;
    quizTimerSeconds.value = _box.read<int>('quiz_timer_seconds') ?? 15;
  }

  void _initFirebaseSync() {
    try {
      if (Firebase.apps.isNotEmpty) {
        _authSub = FirebaseAuth.instance.authStateChanges().listen((user) {
          if (user != null) {
            _listenToUserFirebaseSettings(user.uid);
          } else {
            _settingsSub?.cancel();
          }
        });
      }
    } catch (_) {}
  }

  void _listenToUserFirebaseSettings(String uid) {
    _settingsSub?.cancel();
    try {
      if (Firebase.apps.isEmpty) return;
      final doc = FirebaseFirestore.instance.collection('users').doc(uid);
      _settingsSub = doc.snapshots().listen((snap) {
        if (!snap.exists) return;
        final data = snap.data();
        if (data == null) return;

        if (data['isDarkMode'] is bool && data['isDarkMode'] != isDarkMode.value) {
          isDarkMode.value = data['isDarkMode'] as bool;
          _write('is_dark_mode', isDarkMode.value);
          Get.changeThemeMode(isDarkMode.value ? ThemeMode.dark : ThemeMode.light);
        }
        if (data['selectedThemeName'] is String &&
            data['selectedThemeName'] != selectedThemeName.value) {
          selectedThemeName.value = data['selectedThemeName'] as String;
          _write('selected_theme_name', selectedThemeName.value);
          _refreshAccent();
        }
        if (data['fontSize'] is String) {
          fontSize.value = data['fontSize'] as String;
          fontScale.value = _calcFontScale(fontSize.value);
          _write('font_size', fontSize.value);
        }
        if (data['dailyGoal'] is int) {
          dailyGoal.value = data['dailyGoal'] as int;
          _write('daily_goal', dailyGoal.value);
        }
        if (data['soundEffects'] is bool) {
          soundEffects.value = data['soundEffects'] as bool;
          _write('sound_effects', soundEffects.value);
        }
      }, onError: (e) {
        debugPrint('Error listening to Firebase settings: $e');
      });
    } catch (_) {}
  }

  void _syncToFirebase(Map<String, dynamic> data) {
    try {
      if (Firebase.apps.isNotEmpty) {
        final uid = FirebaseAuth.instance.currentUser?.uid;
        if (uid != null) {
          FirebaseFirestore.instance.collection('users').doc(uid).set(
            {
              ...data,
              'settingsLastUpdated': FieldValue.serverTimestamp(),
            },
            SetOptions(merge: true),
          ).catchError((e) {
            debugPrint('Error syncing settings to Firebase: $e');
          });
        }
      }
    } catch (_) {}
  }

  double _calcFontScale(String size) {
    switch (size) {
      case 'S':
        return 0.88;
      case 'L':
        return 1.16;
      case 'M':
      default:
        return 1.0;
    }
  }

  void _write(String key, dynamic value) {
    try {
      _box.write(key, value);
    } catch (_) {}
  }

  void toggleDarkMode(bool value) {
    isDarkMode.value = value;
    _write('is_dark_mode', value);
    _syncToFirebase({'isDarkMode': value});
    Get.changeThemeMode(value ? ThemeMode.dark : ThemeMode.light);
  }

  void setTheme(ThemeColorOption theme, {bool showSnackbar = true}) {
    selectedThemeName.value = theme.name;
    primaryColor.value = theme.primary;
    _write('selected_theme_name', theme.name);
    _write('selected_primary_color', theme.primary.toARGB32());
    _syncToFirebase({
      'selectedThemeName': theme.name,
      'selectedPrimaryColor': theme.primary.toARGB32(),
    });
    _refreshAccent();
    if (showSnackbar) {
      showAppSnackbar('Theme Updated', 'Switched theme accent to ${theme.name}');
    }
  }

  static ThemeColorOption _themeNamed(String? name) => availableThemes.firstWhere(
    (t) => t.name == name,
    orElse: () => availableThemes.first,
  );

  /// Loads the accent before the first frame, so the app does not start in the
  /// default color and then switch.
  static void applySavedAccent(GetStorage box) {
    final theme = _themeNamed(box.read<String>('selected_theme_name'));
    AppColors.applyAccent(primary: theme.primary, primaryDark: theme.primaryDark);
  }

  void _applyAccent() {
    final theme = _themeNamed(selectedThemeName.value);
    primaryColor.value = theme.primary;
    AppColors.applyAccent(primary: theme.primary, primaryDark: theme.primaryDark);
  }

  /// Applies the accent and rebuilds every screen with it.
  void _refreshAccent() {
    _applyAccent();
    if (Get.context == null) return;
    Get.rootController
      ..theme = AppTheme.lightTheme
      ..darkTheme = AppTheme.darkTheme
      ..update();
  }

  void setFontSize(String size) {
    fontSize.value = size;
    fontScale.value = _calcFontScale(size);
    _write('font_size', size);
    _syncToFirebase({'fontSize': size});
  }

  void incrementDailyGoal() {
    if (dailyGoal.value < 100) {
      dailyGoal.value += 5;
      _write('daily_goal', dailyGoal.value);
      _syncToFirebase({'dailyGoal': dailyGoal.value});
    }
  }

  void decrementDailyGoal() {
    if (dailyGoal.value > 5) {
      dailyGoal.value -= 5;
      _write('daily_goal', dailyGoal.value);
      _syncToFirebase({'dailyGoal': dailyGoal.value});
    }
  }

  void toggleSoundEffects(bool value) {
    soundEffects.value = value;
    _write('sound_effects', value);
    _syncToFirebase({'soundEffects': value});
  }

  Future<void> updateUserDisplayName(String name) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return;

    try {
      if (Firebase.apps.isNotEmpty) {
        final user = FirebaseAuth.instance.currentUser;
        if (user != null) {
          await user.updateDisplayName(trimmed);
          await FirebaseFirestore.instance.collection('users').doc(user.uid).set(
            {'displayName': trimmed},
            SetOptions(merge: true),
          );
        }
      }
      if (Get.isRegistered<HomeController>()) {
        Get.find<HomeController>().userCustomName.value = trimmed;
      }
      showAppSnackbar('Profile Updated', 'Display name updated to $trimmed');
    } catch (e) {
      debugPrint('Error updating display name: $e');
      showAppSnackbar(
        'Could not update name',
        'Check your connection and try again.',
        isError: true,
      );
    }
  }

  void updateQuizPreferences({
    String? format,
    int? options,
    int? timer,
  }) {
    if (format != null) {
      quizFormat.value = format;
      _write('quiz_format', format);
      _syncToFirebase({'quizFormat': format});
    }
    if (options != null) {
      quizOptionsCount.value = options;
      _write('quiz_options_count', options);
      _syncToFirebase({'quizOptionsCount': options});
    }
    if (timer != null) {
      quizTimerSeconds.value = timer;
      _write('quiz_timer_seconds', timer);
      _syncToFirebase({'quizTimerSeconds': timer});
    }
  }

  // ================= Backup & Restore =================
  Future<String> exportBackupData() async {
    List<FlashcardModel> cards = [];
    if (Get.isRegistered<HomeController>()) {
      cards = Get.find<HomeController>().allFlashcards;
    } else if (Get.isRegistered<FlashcardController>()) {
      cards = Get.find<FlashcardController>().flashcards;
    }

    final backupPayload = {
      'app': 'FlashcardQuiz',
      'version': '1.0.0',
      'exportedAt': DateTime.now().toIso8601String(),
      'totalCards': cards.length,
      'settings': {
        'dailyGoal': dailyGoal.value,
        'fontSize': fontSize.value,
        'selectedTheme': selectedThemeName.value,
        'isDarkMode': isDarkMode.value,
      },
      'flashcards': cards.map((c) => {
        'id': c.id,
        'question': c.question,
        'answer': c.answer,
        'categoryId': c.categoryId,
        'categoryName': c.categoryName,
        'topic': c.topic,
        'difficulty': c.difficulty,
        'isFavorite': c.isFavorite,
        'isRead': c.isRead,
        'reviewCount': c.reviewCount,
        'lastReviewedAt': c.lastReviewedAt?.toIso8601String(),
        'createdAt': c.createdAt.toIso8601String(),
        'updatedAt': c.updatedAt.toIso8601String(),
      }).toList(),
    };

    final jsonStr = const JsonEncoder.withIndent('  ').convert(backupPayload);
    await Clipboard.setData(ClipboardData(text: jsonStr));
    return jsonStr;
  }

  Future<int> importRestoreData(String jsonString) async {
    try {
      final dynamic decoded = jsonDecode(jsonString);
      if (decoded is! Map<String, dynamic> || !decoded.containsKey('flashcards')) {
        throw const FormatException('Invalid backup file format. "flashcards" list missing.');
      }

      final rawList = decoded['flashcards'] as List<dynamic>;
      final List<FlashcardModel> importedCards = [];

      for (final (index, item) in rawList.indexed) {
        if (item is Map<String, dynamic>) {
          final id = item['id']?.toString() ?? '';
          importedCards.add(
            FlashcardModel(
              id: id.isNotEmpty
                  ? id
                  : 'card_${DateTime.now().millisecondsSinceEpoch}_$index',
              question: item['question']?.toString() ?? '',
              answer: item['answer']?.toString() ?? '',
              categoryId: item['categoryId']?.toString() ?? 'general',
              categoryName: item['categoryName']?.toString() ?? 'General',
              topic: item['topic']?.toString() ?? '',
              difficulty: item['difficulty']?.toString() ?? 'medium',
              isFavorite: item['isFavorite'] == true,
              isRead: item['isRead'] == true,
              reviewCount: (item['reviewCount'] as num?)?.toInt() ?? 0,
              lastReviewedAt:
                  DateTime.tryParse(item['lastReviewedAt']?.toString() ?? ''),
              createdAt: item['createdAt'] != null
                  ? DateTime.tryParse(item['createdAt']) ?? DateTime.now()
                  : DateTime.now(),
              updatedAt: item['updatedAt'] != null
                  ? DateTime.tryParse(item['updatedAt']) ?? DateTime.now()
                  : DateTime.now(),
            ),
          );
        }
      }

      if (importedCards.isEmpty) {
        throw const FormatException('No valid flashcards found in backup.');
      }

      // Save to Firestore if authenticated
      if (Get.isRegistered<AuthRepository>() && Get.isRegistered<FlashcardRepository>()) {
        final authRepo = Get.find<AuthRepository>();
        final flashRepo = Get.find<FlashcardRepository>();
        final user = authRepo.currentUser;
        if (user != null) {
          for (final card in importedCards) {
            await flashRepo.createFlashcard(user.uid, card);
          }
        }
      }

      // Refresh in controllers
      if (Get.isRegistered<FlashcardController>()) {
        _mergeCards(Get.find<FlashcardController>().flashcards, importedCards);
      }
      if (Get.isRegistered<HomeController>()) {
        _mergeCards(Get.find<HomeController>().allFlashcards, importedCards);
      }

      return importedCards.length;
    } catch (e) {
      debugPrint('Restore error: $e');
      rethrow;
    }
  }

  /// Replaces cards that already exist and adds the rest.
  void _mergeCards(RxList<FlashcardModel> target, List<FlashcardModel> imported) {
    final importedIds = imported.map((c) => c.id).toSet();
    target.assignAll([
      ...imported,
      ...target.where((c) => !importedIds.contains(c.id)),
    ]);
  }

  @override
  void onClose() {
    _settingsSub?.cancel();
    _authSub?.cancel();
    super.onClose();
  }
}
