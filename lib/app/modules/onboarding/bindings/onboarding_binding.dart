import 'package:get/get.dart';

import '../../../data/controllers/base_controller.dart';
import '../controllers/onboarding_controller.dart';

class OnboardingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BaseController>(() => BaseController(), fenix: true);
    Get.lazyPut<OnboardingController>(() => OnboardingController());
  }
}
