import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:logger/logger.dart';
import 'package:waveclubs_flutter/app/data/services/auth_service.dart';
import 'package:waveclubs_flutter/app/data/services/data_service.dart';
import '../../../routes/app_pages.dart';

class SplashController extends GetxController {
  final _box = GetStorage();
  final _logger = Logger();

  @override
  void onReady() {
    super.onReady();
    _initApp();
  }

  Future<void> _initApp() async {
    await Future.delayed(const Duration(seconds: 2));
    final authService = Get.find<AuthService>();
    final hasToken = _box.read('custom_jwt_token') != null;

    if (hasToken) {
      final isValid = await authService.validateSession();
      if (isValid) {
        _logger.i('Session valid — navigating to home');
        Get.find<DataService>().init();
        Get.offAllNamed(Routes.HOME);
        return;
      }
      _logger.w('Session invalid — clearing token');
    }

    final onboardingDone = _box.read('onboarding_completed') ?? false;

    if (onboardingDone) {
      _logger.i('Onboarding done — navigating to login');
      Get.offAllNamed(Routes.LOGIN);
    } else {
      _logger.i('First launch — starting onboarding');
      Get.offAllNamed(Routes.ONBOARDING_WELCOME);
    }
  }
}
