import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide Response, FormData, MultipartFile;
import 'package:get_storage/get_storage.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:logger/logger.dart';
import 'package:waveclubs_flutter/app/routes/app_pages.dart';

import '../../constants/api_constants.dart';

/// Base provider with Dio interceptors for:
/// - Automatic JWT injection on authenticated requests
/// - Automatic token refresh on 401 (expired access token)
/// - Centralized error handling with snackbars
abstract class BaseProvider {
  final dio = Dio();
  final box = GetStorage();
  final Logger logger = Logger();

  /// Guard to prevent concurrent refresh attempts
  bool _isRefreshing = false;

  /// Completer that pending requests wait on while a refresh is in progress
  Completer<String?>? _refreshCompleter;

  /// Public routes that don't need a Bearer token
  static const List<String> _publicRoutes = [
    ApiConstants.AUTH_LOGIN,
    ApiConstants.AUTH_SIGNUP,
    ApiConstants.AUTH_SOCIAL,
    ApiConstants.AUTH_REFRESH,
  ];

  /// Routes that should never trigger a token refresh on 401
  static const List<String> _noRefreshRoutes = [
    ApiConstants.AUTH_LOGIN,
    ApiConstants.AUTH_SIGNUP,
    ApiConstants.AUTH_SOCIAL,
    ApiConstants.AUTH_REFRESH,
  ];

  BaseProvider() {
    _init();
  }

  /// Refresh the access token using the stored refresh token.
  ///
  /// The backend `/auth/refresh` reads the refresh token from `cookie.Authorization`.
  /// Dio must send it as a real `Cookie` header so Elysia's cookie parser can find it.
  /// A **separate** Dio instance is used to avoid triggering the interceptor again.
  Future<String?> _refreshAccessToken() async {
    // If another call is already refreshing, wait for its result
    if (_isRefreshing && _refreshCompleter != null) {
      logger.d('Refresh already in progress — waiting…');
      return _refreshCompleter!.future;
    }

    final refreshToken = box.read('refresh_token');
    if (refreshToken == null) {
      logger.w('No refresh_token stored — cannot refresh');
      return null;
    }

    _isRefreshing = true;
    _refreshCompleter = Completer<String?>();

    try {
      logger.i('Attempting token refresh…');

      // Use a standalone Dio so the request does NOT hit our interceptor
      final refreshDio = Dio(
        BaseOptions(
          baseUrl: ApiConstants.BASE_URL,
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 10),
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
            // Send the refresh token as a Cookie so Elysia's cookie parser
            // exposes it via `cookie.Authorization`
            'Cookie': 'Authorization=$refreshToken',
          },
        ),
      );

      final response = await refreshDio.post(ApiConstants.AUTH_REFRESH);

      if (response.statusCode == 200 && response.data != null) {
        final newToken = response.data['token'];
        if (newToken != null) {
          box.write('custom_jwt_token', newToken);
          logger.i('Access token refreshed successfully');
          _refreshCompleter!.complete(newToken);
          return newToken;
        }
      }

      logger.w('Refresh response did not contain a token');
      _refreshCompleter!.complete(null);
      return null;
    } catch (e) {
      logger.e('Token refresh failed', error: e);
      _refreshCompleter!.complete(null);
      return null;
    } finally {
      _isRefreshing = false;
      _refreshCompleter = null;
    }
  }

  void _init() {
    dio.options = BaseOptions(
      baseUrl: ApiConstants.BASE_URL,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      sendTimeout: const Duration(seconds: 15),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        // ─── Request: inject Bearer token ──────────────────────
        onRequest: (options, handler) {
          // Skip token injection for public auth routes
          if (_publicRoutes.any((route) => options.path.contains(route))) {
            logger.d('REQ [${options.method}] => ${options.path} (public)');
            return handler.next(options);
          }

          // Inject the stored access token
          final accessToken = box.read('custom_jwt_token');
          if (accessToken != null && accessToken.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $accessToken';
          }

          logger.d('REQ [${options.method}] => ${options.path}');
          return handler.next(options);
        },

        // ─── Response: log success ─────────────────────────────
        onResponse: (response, handler) {
          logger.i(
            'RES [${response.statusCode}] => ${response.requestOptions.path}',
          );
          return handler.next(response);
        },

        // ─── Error: handle status codes + token refresh ────────
        onError: (DioException e, handler) async {
          final statusCode = e.response?.statusCode;
          final path = e.requestOptions.path;

          logger.e('ERR [$statusCode] => $path', error: e.error);

          if (e.response == null) {
            // Network error — no response at all
            _showErrorSnackbar('Network error. Please check your connection.');
            return handler.next(e);
          }

          switch (statusCode) {
            // ─── 401 Unauthorized — attempt token refresh ───────
            case 401:
              // Don't retry auth endpoints — they have their own error handling
              if (_noRefreshRoutes.any((route) => path.contains(route))) {
                return handler.next(e);
              }

              try {
                // Attempt to refresh the access token
                final newToken = await _refreshAccessToken();

                if (newToken != null) {
                  logger.i('Retrying original request with refreshed token');

                  // Retry the original request with the new token.
                  // Use a **separate** Dio instance to avoid re-entering
                  // this interceptor (which could cause an infinite loop).
                  final retryOptions = e.requestOptions;
                  retryOptions.headers['Authorization'] = 'Bearer $newToken';

                  final retryDio = Dio(
                    BaseOptions(
                      baseUrl: retryOptions.baseUrl,
                      connectTimeout: const Duration(seconds: 15),
                      receiveTimeout: const Duration(seconds: 15),
                    ),
                  );

                  final retryResponse = await retryDio.fetch(retryOptions);
                  return handler.resolve(retryResponse);
                }

                // Refresh failed — session expired, force logout
                _handleSessionExpired();
                return;
              } on DioException catch (retryError) {
                logger.e('Retry after refresh failed', error: retryError.error);
                // Refresh or retry failed — session expired
                _handleSessionExpired();
                return;
              }

            // ─── 400 Bad Request ───────────────────────────────
            case 400:
              final message = _extractMessage(e.response?.data);
              _showErrorSnackbar(
                message ?? 'Invalid request. Please check your input.',
              );
              return handler.next(e);

            // ─── 403 Forbidden ─────────────────────────────────
            case 403:
              _showErrorSnackbar('Invalid email or password.');
              return handler.next(e);

            // ─── 404 Not Found ─────────────────────────────────
            case 404:
              final message = _extractMessage(e.response?.data);
              _showErrorSnackbar(message ?? 'Resource not found.');
              return handler.next(e);

            // ─── 409 Conflict ──────────────────────────────────
            case 409:
              final message = _extractMessage(e.response?.data);
              _showErrorSnackbar(message ?? 'This resource already exists.');
              return handler.next(e);

            // ─── 422 Validation Error ──────────────────────────
            case 422:
              final message = _extractMessage(e.response?.data);
              _showErrorSnackbar(message ?? 'Validation error.');
              return handler.next(e);

            // ─── 500 Internal Server Error ─────────────────────
            case 500:
              _showErrorSnackbar('Server error. Please try again later.');
              return handler.next(e);

            // ─── Default ───────────────────────────────────────
            default:
              final message = _extractMessage(e.response?.data);
              _showErrorSnackbar(message ?? 'Something went wrong.');
              return handler.next(e);
          }
        },
      ),
    );
  }

  // ─── Helpers ───────────────────────────────────────────────

  /// Extract error message from response data
  String? _extractMessage(dynamic data) {
    if (data is Map<String, dynamic> && data.containsKey('message')) {
      return data['message']?.toString();
    }
    return null;
  }

  /// Show a styled error snackbar
  void _showErrorSnackbar(String message) {
    if (!Get.isSnackbarOpen) {
      Get.showSnackbar(
        GetSnackBar(
          message: message,
          title: 'Error',
          duration: const Duration(seconds: 3),
          margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
          borderRadius: 16,
          backgroundColor: const Color(0xFF0A2A3C).withValues(alpha: 0.95),
          snackStyle: SnackStyle.FLOATING,
          titleText: Text(
            'Error',
            style: GoogleFonts.poppins(
              color: Colors.redAccent,
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
          messageText: Text(
            message,
            style: GoogleFonts.poppins(color: Colors.white70, fontSize: 12),
          ),
        ),
      );
    }
  }

  /// Handle session expiration — clear auth and redirect to signup
  void _handleSessionExpired() {
    _showErrorSnackbar('Your session has expired. Please sign in again.');
    box.remove('custom_jwt_token');
    box.remove('refresh_token');
    box.remove('user_data');
    Get.offAllNamed(Routes.ONBOARDING_SIGNUP);
  }
}
