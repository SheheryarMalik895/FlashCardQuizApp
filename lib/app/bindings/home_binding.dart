import 'package:get/get.dart';

import '../../features/flashcards/controllers/flashcard_controller.dart';
import '../../features/home/controllers/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    // Created eagerly so both belong to the home route. Created lazily, the
    // flashcard controller would belong to whichever screen used it first and
    // be deleted when, for example, the add screen is closed.
    Get.put<HomeController>(HomeController(Get.find()));
    Get.put<FlashcardController>(FlashcardController(Get.find()));
  }
}
