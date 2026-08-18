import 'package:get/get.dart';

import '../../features/splash/views/splash_view.dart';
import '../../app/bindings/splash_binding.dart';
import '../../features/onboarding/views/onboarding_view.dart';
import '../../app/bindings/onboarding_binding.dart';
import '../../features/auth/views/login_view.dart';
import '../../features/auth/views/register_view.dart';
import '../../features/home/views/home_view.dart';
import '../../app/bindings/auth_binding.dart';
import '../../app/bindings/home_binding.dart';
import 'app_routes.dart';
import '../../features/flashcards/views/flashcards_view.dart';
import '../../features/flashcards/views/add_edit_flashcard_view.dart';
import '../../app/bindings/flashcards_binding.dart';

class AppPages {
  static const initial = AppRoutes.splash;

  static final pages = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: AppRoutes.onboarding,
      page: () => const OnboardingView(),
      binding: OnboardingBinding(),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.register,
      page: () => const RegisterView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: AppRoutes.flashcards,
      page: () => FlashcardsView(),
      binding: FlashcardsBinding(),
    ),
    GetPage(
      name: AppRoutes.addFlashcard,
      page: () => const AddEditFlashcardView(),
      binding: FlashcardsBinding(),
    ),
    GetPage(
      name: AppRoutes.editFlashcard,
      page: () => const AddEditFlashcardView(),
      binding: FlashcardsBinding(),
    ),
  ];
}

