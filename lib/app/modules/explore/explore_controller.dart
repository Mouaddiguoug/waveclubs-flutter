import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:waveclubs_flutter/app/data/models/recommendation_item.dart';
import '../../data/models/user.dart';
import '../../data/models/session.dart';
import '../../data/models/lesson.dart';
import '../../data/providers/sessions_provider.dart';
import '../../data/providers/lessons_provider.dart';
import '../../data/providers/recommendations_provider.dart';
import '../../data/models/explore_category.dart';
import '../../data/providers/categories_provider.dart';

class ExploreController extends GetxController {
  final box = GetStorage();
  final SessionsProvider _sessionsProvider = SessionsProvider();
  final LessonsProvider _lessonsProvider = LessonsProvider();
  final RecommendationsProvider _recommendationsProvider =
      RecommendationsProvider();
  final CategoriesProvider _categoriesProvider = CategoriesProvider();

  WaveUser? currentUser;
  bool isLoadingLocations = true;
  bool isLoadingRecommendations = true;
  bool isLoadingCategories = true;
  bool isLoadingCategoryItems = false;
  List<String> dynamicLocations = [];
  String selectedLocation = 'Loading...';

  RxList<Session> allSessions = <Session>[].obs;
  RxList<Lesson> allLessons = <Lesson>[].obs;
  RxList<RecommendationItem> recommendedItems = <RecommendationItem>[].obs;

  RxList<ExploreCategory> categories = <ExploreCategory>[].obs;
  RxString selectedCategoryId = ''.obs;
  RxList<RecommendationItem> categoryItems = <RecommendationItem>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadUserData();
    _fetchInitialData();
  }

  Future<void> _fetchInitialData() async {
    await _fetchCategories();
    _fetchLocations();
  }

  void _loadUserData() {
    final userData = box.read('user_data');
    if (userData != null) {
      currentUser = WaveUser.fromJson(Map<String, dynamic>.from(userData));
      update();
    }
  }

  Future<void> _fetchLocations() async {
    isLoadingLocations = true;
    update();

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
        selectedLocation = dynamicLocations.first;
      } else {
        selectedLocation = 'Everywhere';
      }

      // Fetch recommendations and category items for the initially selected location
      _fetchRecommendations();
      _fetchCategoryItems();
    } catch (e) {
      selectedLocation = 'Everywhere';
      _fetchRecommendations();
      _fetchCategoryItems();
    } finally {
      isLoadingLocations = false;
      update();
    }
  }

  Future<void> _fetchRecommendations() async {
    isLoadingRecommendations = true;
    update();

    try {
      final items = await _recommendationsProvider.fetchRecommendations(
        location: selectedLocation == 'Everywhere' ? null : selectedLocation,
      );
      recommendedItems.assignAll(items);
    } catch (e) {
      print('Error in _fetchRecommendations: $e');
    } finally {
      isLoadingRecommendations = false;
      update();
    }
  }

  Future<void> _fetchCategories() async {
    isLoadingCategories = true;
    update();

    try {
      final items = await _categoriesProvider.fetchCategories();
      categories.assignAll(items);
      if (categories.isNotEmpty) {
        selectedCategoryId.value = categories.first.id;
      }
    } catch (e) {
      print('Error fetching categories: $e');
    } finally {
      isLoadingCategories = false;
      update();
    }
  }

  Future<void> _fetchCategoryItems() async {
    if (selectedCategoryId.value.isEmpty) return;

    isLoadingCategoryItems = true;
    update();

    try {
      final items = await _categoriesProvider.fetchCategoryItems(
        categoryId: selectedCategoryId.value,
        location: selectedLocation == 'Everywhere' ? null : selectedLocation,
      );
      categoryItems.assignAll(items);
    } catch (e) {
      print('Error fetching category items: $e');
    } finally {
      isLoadingCategoryItems = false;
      update();
    }
  }

  String get userFirstName {
    if (currentUser?.name == null || currentUser!.name!.isEmpty)
      return 'Surfer';
    return currentUser!.name!.split(' ').first;
  }

  List<String> get availableLocations => dynamicLocations;

  void setLocation(String location) {
    if (selectedLocation != location) {
      selectedLocation = location;
      _fetchRecommendations(); // Refetch when location changes
      _fetchCategoryItems();
    }
    update();
  }

  void setCategory(String categoryId) {
    if (selectedCategoryId.value != categoryId) {
      selectedCategoryId.value = categoryId;
      _fetchCategoryItems();
    }
  }
}
