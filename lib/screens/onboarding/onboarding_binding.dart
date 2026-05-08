import 'package:get/get.dart';
import 'package:waveclubs_flutter/screens/onboarding/onboarding_controller.dart';
import 'package:waveclubs_flutter/data/controllers/base_controller.dart';

class OnboardingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BaseController>(() => BaseController(), fenix: true);
    Get.lazyPut<OnboardingController>(() => OnboardingController());
  }
}
