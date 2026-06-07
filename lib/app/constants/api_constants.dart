import 'dart:io';

class ApiConstants {
  ApiConstants._();

  // Route intelligently based on Emulator/Simulator
  static String get BASE_URL {
    if (Platform.isAndroid) {
      return /*"https://api.waveclubs.com";*//*"http://10.0.2.2:3000";*/ "http://10.103.160.76:3000";
    } else {
      return "https://api.waveclubs.com";
    }
  }

  static String get WS_BASE_URL {
    if (Platform.isAndroid) {
      return /*"wss://api.waveclubs.com";*/  /*"ws://10.0.2.2:3000"*/ "ws://10.103.160.76:3000";
    } else {
      return "wss://api.waveclubs.com";
    }
  }

  static const String EXPLORE_CHAT_WS = "/explore-chat/ws";

  // Endpoints matching the Elysia backend architecture
  static const String AUTH = "/auth";
  static const String USERS = "/users";
  static const String ORGANIZATION = "/organization";
  static const String SESSIONS = "/sessions";
  static const String COURSES = "/courses";
  static const String RECOMMENDATIONS = "/recommendations";
  static const String SPOT = "/spot";
  static const String BOOKINGS = "/bookings";
  static const String EQUIPMENT = "/equipment";
  static const String RENTAL = "/rental";
  static const String WALLET = "/wallet";
  static const String ADMIN = "/admin";
  static const String NOTIFICATIONS = "/notifications";
  static const String UPLOAD = "/upload";

  // Auth endpoints
  static const String AUTH_SIGNUP = "/auth/signup";
  static const String AUTH_LOGIN = "/auth/login";
  static const String AUTH_SOCIAL = "/auth/social";
  static const String AUTH_LOGOUT = "/auth/logout";
  static const String AUTH_REFRESH = "/auth/refresh";
  static const String USER_ME = "/user/me";
}
