import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:logger/logger.dart';
import 'package:waveclubs_flutter/data/controllers/auth_controller.dart';
import 'package:waveclubs_flutter/routes/paths.dart';

class SplashController extends GetxController {
  final box = GetStorage();

  @override
  void onInit() {
    super.onInit();
    _startSplash();
  }

  void _startSplash() async {
    await Future.delayed(const Duration(seconds: 2));

    // Register AuthController globally so it's available everywhere
    final authController = Get.put(AuthController(), permanent: true);

    // 1. Check if user has a stored JWT
    final bool hasToken = box.read('custom_jwt_token') != null;

    if (hasToken) {
      // 2. Validate the token with the backend
      final isValid = await authController.validateSession();
      if (isValid) {
        Logger().i('Session valid — navigating to home');
        Get.offAllNamed(Paths.HOME);
        return;
      }
      // Token invalid/expired — fall through
      Logger().w('Session invalid — clearing token');
    }

    // 3. Check onboarding completion
    final bool onboardingDone = box.read('onboarding_completed') ?? false;

    if (onboardingDone) {
      Logger().i('Onboarding done — navigating to signup');
      Get.offAllNamed(Paths.ONBOARDING_SIGNUP);
    } else {
      Logger().i('First launch — starting onboarding');
      Get.offAllNamed(Paths.ONBOARDING_WELCOME);
    }
  }
}
