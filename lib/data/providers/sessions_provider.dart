import 'package:waveclubs_flutter/constants/api_constants.dart';
import 'package:waveclubs_flutter/data/models/session.dart';
import 'package:waveclubs_flutter/data/providers/base_provider.dart';

class SessionsProvider extends BaseProvider {
  Future<List<Session>> fetchSessions() async {
    try {
      final response = await dio.get(ApiConstants.COURSES);
      if (response.statusCode == 200 && response.data != null) {
        final List<dynamic> sessionsJson = response.data['sessions'] ?? [];
        return sessionsJson
            .map((json) => Session.fromJson(Map<String, dynamic>.from(json)))
            .toList();
      }
      return [];
    } catch (e) {
      logger.e('Failed to fetch sessions', error: e);
      return [];
    }
  }
}
