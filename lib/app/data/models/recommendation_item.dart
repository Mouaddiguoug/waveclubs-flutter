import 'package:logger/logger.dart';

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


class RecommendationItemData{
  final String id;
  final String name;
  final String city;
  final String country;
  final String type;
  final List<String> images;

  RecommendationItemData({
    required this.id,
    required this.name,
    required this.city,
    required this.country,
    required this.type,
    required this.images,
  });

  factory RecommendationItemData.fromJson(Map<String, dynamic> json) {
    return RecommendationItemData(
      id: json['id'],
      name: json['name'],
      city: json['city'],
      country: json['country'],
      type: json['type'],
      images: json['images']?.cast<String>() ?? <String>[],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'city': city,
    'country': country,
    'type': type,
    'images': images,
  };
}