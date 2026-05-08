import 'package:waveclubs_flutter/constants/api_constants.dart';
import 'package:waveclubs_flutter/data/providers/base_provider.dart';

class AuthProvider extends BaseProvider {
  /// POST /auth/signup
  Future<Map<String, dynamic>> signup({
    required String email,
    required String password,
    required String name,
    required String userName,
    String? skillLevel,
    double? waveMin,
    double? waveMax,
    double? windTolerance,
  }) async {
    final response = await dio.post(
      ApiConstants.AUTH_SIGNUP,
      data: {
        'data': {
          'email': email,
          'password': password,
          'name': name,
          'userName': userName,
          'role': 'user',
          if (skillLevel != null) 'skillLevel': skillLevel,
          if (waveMin != null) 'waveMin': waveMin,
          if (waveMax != null) 'waveMax': waveMax,
          if (windTolerance != null) 'windTolerance': windTolerance,
        },
      },
    );
    return response.data;
  }

  /// POST /auth/login
  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final response = await dio.post(
      ApiConstants.AUTH_LOGIN,
      data: {
        'data': {
          'email': email,
          'password': password,
        },
      },
    );
    return response.data;
  }

  /// POST /auth/social — Firebase token exchange
  Future<Map<String, dynamic>> socialAuth({
    required String idToken,
    required String provider,
    String? name,
    String? userName,
    String? skillLevel,
    double? waveMin,
    double? waveMax,
    double? windTolerance,
  }) async {
    final response = await dio.post(
      ApiConstants.AUTH_SOCIAL,
      data: {
        'data': {
          'idToken': idToken,
          'provider': provider,
          if (name != null) 'name': name,
          if (userName != null) 'userName': userName,
          if (skillLevel != null) 'skillLevel': skillLevel,
          if (waveMin != null) 'waveMin': waveMin,
          if (waveMax != null) 'waveMax': waveMax,
          if (windTolerance != null) 'windTolerance': windTolerance,
        },
      },
    );
    return response.data;
  }

  /// GET /user/me — validate session
  Future<Map<String, dynamic>> getCurrentUser() async {
    final response = await dio.get(ApiConstants.USER_ME);
    return response.data;
  }

  /// POST /auth/logout
  Future<void> logout() async {
    try {
      await dio.post(ApiConstants.AUTH_LOGOUT);
    } catch (_) {
      // Don't throw — we'll clear local state regardless
    }
  }
}
