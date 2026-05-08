import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:waveclubs_flutter/data/models/Onboarding.dart';
import 'package:waveclubs_flutter/data/models/lesson.dart';
import 'package:waveclubs_flutter/data/providers/lessons_provider.dart';
import 'package:waveclubs_flutter/routes/paths.dart';

class OnboardingController extends GetxController {
  final box = GetStorage();
  final onboardingState = Onboarding().obs;

  // Dependencies
  final LessonsProvider _lessonsProvider = LessonsProvider();

  var isLoadingLocation = false.obs;
  var isLoadingRecommendations = false.obs;
  var recommendations = <Lesson>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadState();
  }

  void _loadState() {
    final data = box.read('onboarding_state');
    if (data != null) {
      onboardingState.value = Onboarding.fromJson(
        Map<String, dynamic>.from(data),
      );
      onboardingState.refresh();
    }
  }

  void _saveState() {
    box.write('onboarding_state', onboardingState.value.toJson());
  }

  void setLocation(double lat, double lng) {
    onboardingState.update((state) {
      state?.lat = lat;
      state?.lng = lng;
    });
    _saveState();
  }

  void setSkillLevel(String skillLevel) {
    onboardingState.update((state) {
      state?.skillLevel = skillLevel;
    });
    _saveState();
    Get.toNamed(Paths.ONBOARDING_PREFERENCES);
  }

  void setPreferences(double waveMin, double waveMax, double windTolerance) {
    onboardingState.update((state) {
      state?.waveMin = waveMin;
      state?.waveMax = waveMax;
      state?.windTolerance = windTolerance;
    });
    _saveState();
    Get.toNamed(Paths.ONBOARDING_RECOMMENDATION);
  }

  void skipPreferences() {
    Get.toNamed(Paths.ONBOARDING_RECOMMENDATION);
  }

  void completeOnboarding() {
    box.write('onboarding_completed', true);
    Get.toNamed(Paths.ONBOARDING_SIGNUP);
  }

  Future<void> fetchRecommendations() async {
    isLoadingRecommendations.value = true;
    try {
      final lessons = await _lessonsProvider.fetchLessons();
      recommendations.value = lessons;
    } catch (e) {
      recommendations.value = [];
    } finally {
      isLoadingRecommendations.value = false;
    }
  }
}
