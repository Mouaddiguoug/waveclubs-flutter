import 'package:get/get.dart';
import 'package:waveclubs_flutter/routes/paths.dart';
import 'package:waveclubs_flutter/screens/splash/splash_binding.dart';
import 'package:waveclubs_flutter/screens/splash/views/splash.dart';
import 'package:waveclubs_flutter/screens/onboarding/onboarding_binding.dart';
import 'package:waveclubs_flutter/screens/onboarding/views/welcome/welcome_screen.dart';
import 'package:waveclubs_flutter/screens/onboarding/views/location/location_screen.dart';
import 'package:waveclubs_flutter/screens/onboarding/views/skill/skill_screen.dart';
import 'package:waveclubs_flutter/screens/onboarding/views/preferences/preferences_screen.dart';
import 'package:waveclubs_flutter/screens/onboarding/views/recommendation/recommendation_screen.dart';
import 'package:waveclubs_flutter/screens/onboarding/views/signup/signup_screen.dart';
import 'package:waveclubs_flutter/screens/auth/views/login_screen.dart';
import 'package:waveclubs_flutter/screens/bottom_bar.dart';

class Pages {
  Pages._();

  static final routes = [
    GetPage(
      name: Paths.SPLASH,
      page: () => const Splash(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: Paths.ONBOARDING_WELCOME,
      page: () => const WelcomeScreen(),
      binding: OnboardingBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: Paths.ONBOARDING_LOCATION,
      page: () => const LocationScreen(),
      binding: OnboardingBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Paths.ONBOARDING_SKILL,
      page: () => const SkillScreen(),
      binding: OnboardingBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Paths.ONBOARDING_PREFERENCES,
      page: () => const PreferencesScreen(),
      binding: OnboardingBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Paths.ONBOARDING_RECOMMENDATION,
      page: () => const RecommendationScreen(),
      binding: OnboardingBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Paths.ONBOARDING_SIGNUP,
      page: () => const SignupScreen(),
      binding: OnboardingBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Paths.LOGIN,
      page: () => const LoginScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Paths.HOME,
      page: () => const BottomBarScreen(),
      transition: Transition.fadeIn,
    ),
  ];
}
