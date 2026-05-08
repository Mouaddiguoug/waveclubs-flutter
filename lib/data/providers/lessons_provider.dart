import 'package:waveclubs_flutter/constants/api_constants.dart';
import 'package:waveclubs_flutter/data/models/lesson.dart';
import 'package:waveclubs_flutter/data/providers/base_provider.dart';

class LessonsProvider extends BaseProvider {
  Future<List<Lesson>> fetchLessons() async {
    try {
      final response = await dio.get(ApiConstants.COURSES);
      if (response.statusCode == 200 && response.data != null) {
        final List<dynamic> lessonsJson = response.data['courses'] ?? [];
        return lessonsJson
            .map((json) => Lesson.fromJson(Map<String, dynamic>.from(json)))
            .toList();
      }
      return [];
    } catch (e) {
      logger.e('Failed to fetch lessons', error: e);
      return [];
    }
  }
}
