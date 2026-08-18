import 'package:get/get.dart';

import '../../features/flashcards/controllers/flashcard_controller.dart';

class FlashcardsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FlashcardController>(() => FlashcardController(Get.find()));
  }
}
