import 'package:waveclubs_flutter/app/data/models/recommendation_item.dart';

import '../../constants/api_constants.dart';
import 'base_provider.dart';

class RecommendationsProvider extends BaseProvider {
  Future<List<RecommendationItem>> fetchRecommendations({
    String? location,
  }) async {
    try {
      String url = ApiConstants.RECOMMENDATIONS;
      if (location != null && location.isNotEmpty && location != 'Everywhere') {
        url += '?location=$location';
      }

      final response = await dio.get(url);

      if (response.statusCode == 200 && response.data != null) {
        final List<dynamic> rawList = response.data['data'] ?? [];
        return rawList
            .map(
              (item) =>
                  RecommendationItem.fromJson(Map<String, dynamic>.from(item)),
            )
            .toList();
      }
      return [];
    } catch (e) {
      logger.e('Failed to fetch recommendations', error: e);
      return [];
    }
  }
}
