

import '../../constants/api_constants.dart';
import '../models/session_model.dart';
import 'base_provider.dart';

class SessionsProvider extends BaseProvider {
  Future<List<SessionModel>> fetchSessions() async {
    try {
      final response = await dio.get(ApiConstants.COURSES);
      if (response.statusCode == 200 && response.data != null) {
        final List<dynamic> sessionsJson = response.data['sessions'] ?? [];
        return sessionsJson
            .map((json) => SessionModel.fromJson(Map<String, dynamic>.from(json)))
            .toList();
      }
      return [];
    } catch (e) {
      logger.e('Failed to fetch sessions', error: e);
      return [];
    }
  }
}
