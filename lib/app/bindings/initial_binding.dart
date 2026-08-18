import 'package:get/get.dart';

import '../../data/providers/firebase_auth_provider.dart';
import '../../data/providers/firestore_provider.dart';
import '../../data/repositories/auth_repository.dart';
import '../../data/repositories/flashcard_repository.dart';
import '../../core/services/auth_service.dart';
import '../../core/services/settings_service.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    // Core app singletons — eagerly registered so Get.find() always succeeds
    Get.put<SettingsService>(SettingsService(), permanent: true);
    Get.put<FirebaseAuthProvider>(FirebaseAuthProvider(), permanent: true);
    Get.put<FirestoreProvider>(FirestoreProvider(), permanent: true);
    Get.put<AuthRepository>(AuthRepository(Get.find()), permanent: true);
    Get.put<FlashcardRepository>(FlashcardRepository(Get.find()), permanent: true);
    // AuthService listens to auth changes and performs routing
    Get.put<AuthService>(AuthService(Get.find()), permanent: true);
  }
}
