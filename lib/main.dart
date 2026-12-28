import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'app/bindings/initial_binding.dart';
import 'app/routes/app_pages.dart';
import 'app/routes/app_routes.dart';
import 'app/theme/app_theme.dart';
import 'core/services/settings_service.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  bool firebaseOk = DefaultFirebaseOptions.isConfigured;

  if (firebaseOk) {
    try {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
    } catch (err) {
      firebaseOk = false;
      debugPrint('Firebase initialization failed: $err');
    }
  } else {
    debugPrint(
      'Firebase config is placeholder. Run `flutterfire configure` and update firebase_options.dart.',
    );
  }
  await GetStorage.init();
  SettingsService.applySavedAccent(GetStorage());
  runApp(MyApp(firebaseInitialized: firebaseOk));
}

class MyApp extends StatelessWidget {
  final bool firebaseInitialized;

  const MyApp({super.key, this.firebaseInitialized = true});

  @override
  Widget build(BuildContext context) {
    final box = GetStorage();
    final savedIsDark = box.read<bool>('is_dark_mode');
    final initialThemeMode = savedIsDark == null
        ? ThemeMode.system
        : (savedIsDark ? ThemeMode.dark : ThemeMode.light);

    return GetMaterialApp(
      title: 'Flashcard Quiz',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: initialThemeMode,
      initialBinding: InitialBinding(),
      initialRoute: AppRoutes.splash,
      getPages: AppPages.pages,
      builder: (context, child) {
        // Status bar style for screens without an app bar.
        final screen = AnnotatedRegion<SystemUiOverlayStyle>(
          value: Theme.of(context).appBarTheme.systemOverlayStyle!,
          child: child ?? const SizedBox(),
        );
        if (!Get.isRegistered<SettingsService>()) return screen;
        final settings = Get.find<SettingsService>();
        return Obx(() {
          return MediaQuery(
            data: MediaQuery.of(context).copyWith(
              textScaler: TextScaler.linear(settings.fontScale.value),
            ),
            child: screen,
          );
        });
      },
    );
  }
}


