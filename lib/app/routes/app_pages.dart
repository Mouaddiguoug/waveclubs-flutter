import 'package:get/get.dart';

import '../modules/auth/views/login_screen.dart';
import '../modules/onboarding/bindings/onboarding_binding.dart';
import '../modules/onboarding/views/location/location_screen.dart';
import '../modules/onboarding/views/preferences/preferences_screen.dart';
import '../modules/onboarding/views/recommendation/recommendation_screen.dart';
import '../modules/onboarding/views/signup/signup_screen.dart';
import '../modules/onboarding/views/skill/skill_screen.dart';
import '../modules/onboarding/views/welcome/welcome_screen.dart';
import '../modules/splash/bindings/splash_binding.dart';
import '../modules/splash/views/splash.dart';
import '../widgets/bottom_bar.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH;

  static final routes = [
    GetPage(
      name: Routes.SPLASH,
      page: () => const Splash(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: Routes.ONBOARDING_WELCOME,
      page: () => const WelcomeScreen(),
      binding: OnboardingBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: Routes.ONBOARDING_LOCATION,
      page: () => const LocationScreen(),
      binding: OnboardingBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.ONBOARDING_SKILL,
      page: () => const SkillScreen(),
      binding: OnboardingBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.ONBOARDING_PREFERENCES,
      page: () => const PreferencesScreen(),
      binding: OnboardingBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.ONBOARDING_RECOMMENDATION,
      page: () => const RecommendationScreen(),
      binding: OnboardingBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.ONBOARDING_SIGNUP,
      page: () => const SignupScreen(),
      binding: OnboardingBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.LOGIN,
      page: () => const LoginScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.HOME,
      page: () => const BottomBarScreen(),
      transition: Transition.fadeIn,
    ),
  ];
}
