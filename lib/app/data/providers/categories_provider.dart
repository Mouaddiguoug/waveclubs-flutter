import 'package:waveclubs_flutter/app/data/models/recommendation_item.dart';

import 'base_provider.dart';
import '../models/explore_category.dart';

class CategoriesProvider extends BaseProvider {
  Future<List<ExploreCategory>> fetchCategories() async {
    try {
      final response = await dio.get('/categories');
      if (response.statusCode == 200 && response.data != null) {
        final List<dynamic> rawList = response.data['data'] ?? [];
        return rawList
            .map(
              (item) =>
                  ExploreCategory.fromJson(Map<String, dynamic>.from(item)),
            )
            .toList();
      }
      return [];
    } catch (e) {
      logger.e('Failed to fetch categories', error: e);
      return [];
    }
  }

  Future<List<RecommendationItem>> fetchCategoryItems({
    required String categoryId,
    String? location,
  }) async {
    try {
      String url = '/categories/$categoryId/items';
      if (location != null && location.isNotEmpty && location != 'Everywhere') {
        url += '?location=$location';
      }

      final response = await dio.get(url);

      if (response.statusCode == 200 && response.data != null) {
        final List<dynamic> rawList = response.data['data'] ?? [];
        print(rawList);
        return rawList
            .map(
              (item) =>
                  RecommendationItem.fromJson(Map<String, dynamic>.from(item)),
            )
            .toList();
      }
      return [];
    } catch (e) {
      logger.e('Failed to fetch category items', error: e);
      return [];
    }
  }
}
