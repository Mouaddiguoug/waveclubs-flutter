import 'package:waveclubs_flutter/constants/api_constants.dart';

import 'base_provider.dart';

class RecommendationItem {
  final String type; // 'course', 'session', 'course_template', etc.
  final int matchScore;
  final Map<String, dynamic> data;

  RecommendationItem({
    required this.type,
    required this.matchScore,
    required this.data,
  });

  factory RecommendationItem.fromJson(Map<String, dynamic> json) {
    return RecommendationItem(
      type: json['type'] ?? 'unknown',
      matchScore: json['matchScore'] ?? 0,
      data: _deepConvert(json['data'] ?? {}),
    );
  }

  /// Recursively converts all nested Map instances to Map<String, dynamic>
  static Map<String, dynamic> _deepConvert(dynamic value) {
    if (value is Map) {
      return value.map<String, dynamic>(
        (k, v) => MapEntry(k.toString(), v is Map ? _deepConvert(v) : v),
      );
    }
    return {};
  }
}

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
