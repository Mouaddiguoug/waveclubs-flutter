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
