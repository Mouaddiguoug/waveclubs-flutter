

import '../../constants/api_constants.dart';
import '../models/lesson_model.dart';
import 'base_provider.dart';

class LessonsProvider extends BaseProvider {
  Future<List<LessonModel>> fetchLessons() async {
    try {
      final response = await dio.get(ApiConstants.COURSES);
      if (response.statusCode == 200 && response.data != null) {
        final List<dynamic> lessonsJson = response.data['courses'] ?? [];
        return lessonsJson
            .map((json) => LessonModel.fromJson(Map<String, dynamic>.from(json)))
            .toList();
      }
      return [];
    } catch (e) {
      logger.e('Failed to fetch lessons', error: e);
      return [];
    }
  }
}
