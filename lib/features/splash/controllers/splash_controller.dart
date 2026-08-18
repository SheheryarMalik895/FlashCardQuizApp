import 'package:get/get.dart';

class SplashController extends GetxController {
  final RxBool isInitialized = false.obs;

  @override
  void onInit() {
    // Future initialization logic can go here
    isInitialized.value = true;
    super.onInit();
  }
}
