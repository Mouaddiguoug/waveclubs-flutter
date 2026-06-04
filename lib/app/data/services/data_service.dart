import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:logger/logger.dart';
import 'package:waveclubs_flutter/app/data/services/auth_service.dart';

import '../models/explore_category.dart';
import '../models/lesson_model.dart';
import '../models/recommendation_item.dart';
import '../models/session_model.dart';
import '../providers/categories_provider.dart';
import '../providers/lessons_provider.dart';
import '../providers/recommendations_provider.dart';
import '../providers/sessions_provider.dart';

class DataService extends GetxService {
  final box = GetStorage();
  final SessionsProvider _sessionsProvider = SessionsProvider();
  final LessonsProvider _lessonsProvider = LessonsProvider();
  final RecommendationsProvider _recommendationsProvider =
      RecommendationsProvider();
  final CategoriesProvider _categoriesProvider = CategoriesProvider();
  AuthService authService = Get.find();

  var isLoadingLocations = true.obs;
  var isLoadingRecommendations = true.obs;
  var isLoadingCategories = true.obs;
  var isLoadingCategoryItems = false.obs;
  List<String> dynamicLocations = [];
  var selectedLocation = 'Loading...'.obs;
  Rxn<String> userFirstName = Rxn<String>(null);

  RxList<SessionModel> allSessions = <SessionModel>[].obs;
  RxList<LessonModel> allLessons = <LessonModel>[].obs;
  RxList<RecommendationItem> recommendedItems = <RecommendationItem>[].obs;

  RxList<ExploreCategory> categories = <ExploreCategory>[].obs;
  RxString selectedCategoryId = ''.obs;
  RxList<RecommendationItem> categoryItems = <RecommendationItem>[].obs;

  void init() {
    _fetchInitialData();
    userFirstName.value =
        authService.currentUser.value?.name?.split(' ').first ?? "Surfer";
  }

  Future<void> _fetchInitialData() async {
    await _fetchCategories();
    _fetchLocations();
  }

  Future<void> _fetchLocations() async {
    isLoadingLocations(true);

    try {
      final fetchedSessions = await _sessionsProvider.fetchSessions();
      final fetchedLessons = await _lessonsProvider.fetchLessons();

      allSessions.assignAll(fetchedSessions);
      allLessons.assignAll(fetchedLessons);

      final Set<String> cities = {};

      for (var session in fetchedSessions) {
        if (session.organization?.city != null &&
            session.organization!.city!.isNotEmpty) {
          cities.add(session.organization!.city!);
        }
      }

      for (var lesson in fetchedLessons) {
        if (lesson.organization?.city != null &&
            lesson.organization!.city!.isNotEmpty) {
          cities.add(lesson.organization!.city!);
        }
      }

      dynamicLocations = cities.toList()..sort();

      if (dynamicLocations.isNotEmpty) {
        selectedLocation(dynamicLocations.first);
      } else {
        selectedLocation('Everywhere');
      }

      // Fetch recommendations and category items for the initially selected location
      _fetchRecommendations();
      _fetchCategoryItems();
    } catch (e) {
      selectedLocation('Everywhere');
      _fetchRecommendations();
      _fetchCategoryItems();
    } finally {
      isLoadingLocations(false);
    }
  }

  Future<void> _fetchRecommendations() async {
    isLoadingRecommendations(true);

    try {
      final items = await _recommendationsProvider.fetchRecommendations(
        location: selectedLocation.value == 'Everywhere'
            ? null
            : selectedLocation.value,
      );
      recommendedItems.assignAll(items);
    } catch (e) {
      Logger().i('Error in _fetchRecommendations: $e');
    } finally {
      isLoadingRecommendations(false);
    }
  }

  Future<void> _fetchCategories() async {
    isLoadingCategories(true);

    try {
      final items = await _categoriesProvider.fetchCategories();
      categories.assignAll(items);
      if (categories.isNotEmpty) {
        selectedCategoryId.value = categories.first.id;
      }
    } catch (e) {
      Logger().i('Error fetching categories: $e');
    } finally {
      isLoadingCategories(false);
    }
  }

  Future<void> _fetchCategoryItems() async {
    if (selectedCategoryId.value.isEmpty) return;

    isLoadingCategoryItems(true);

    try {
      final items = await _categoriesProvider.fetchCategoryItems(
        categoryId: selectedCategoryId.value,
        location: selectedLocation.value == 'Everywhere' ? null : selectedLocation.value,
      );
      categoryItems.assignAll(items);
    } catch (e) {
      Logger().i('Error fetching category items: $e');
    } finally {
      isLoadingCategoryItems(false);
    }
  }

  List<String> get availableLocations => dynamicLocations;

  void setLocation(String location) {
    if (selectedLocation.value != location) {
      selectedLocation(location);
      _fetchRecommendations(); // Refetch when location changes
      _fetchCategoryItems();
    }
  }

  void setCategory(String categoryId) {
    if (selectedCategoryId.value != categoryId) {
      selectedCategoryId.value = categoryId;
      _fetchCategoryItems();
    }
  }
}
