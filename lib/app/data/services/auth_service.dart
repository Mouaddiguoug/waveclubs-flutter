import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:logger/logger.dart';
import 'package:waveclubs_flutter/app/data/services/data_service.dart';

import '../../routes/app_pages.dart';
import '../models/user.dart';
import '../providers/auth_provider.dart' as wave_auth;

class AuthService extends GetxService{
  final box = GetStorage();
  final Logger _logger = Logger();
  final wave_auth.AuthProvider _authProvider = wave_auth.AuthProvider();

  Rxn<WaveUser> currentUser = Rxn<WaveUser>(null);
  RxBool isLoading = false.obs;
  RxString errorMessage = ''.obs;

  bool get isLoggedIn => box.read('custom_jwt_token') != null;

  // ─── Email Signup ──────────────────────────────────────────
  Future<void> signup({
    required String email,
    required String password,
    required String name,
    required String userName,
  }) async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final prefs = _loadOnboardingPreferences();

      final response = await _authProvider.signup(
        email: email,
        password: password,
        name: name,
        userName: userName,
        skillLevel: prefs['skillLevel'],
        waveMin: prefs['waveMin'],
        waveMax: prefs['waveMax'],
        windTolerance: prefs['windTolerance'],
      );

      _persistAuth(response);
      _logger.i('Signup successful for $email');
      DataService dataService=Get.find();
      dataService.init();
      Get.offAllNamed(Routes.HOME);
    } on DioException catch (e) {
      // BaseProvider shows snackbar; set inline error for the form
      errorMessage.value = _extractErrorMessage(e);
    } catch (e) {
      errorMessage.value = 'Signup failed. Please try again.';
      _logger.e('Signup error', error: e);
    } finally {
      isLoading.value = false;
    }
  }

  // ─── Email Login ───────────────────────────────────────────
  Future<void> login({required String email, required String password}) async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final response = await _authProvider.login(
        email: email,
        password: password,
      );

      _persistAuth(response);
      _logger.i('Login successful for $email');
      DataService dataService=Get.find();
      dataService.init();
      Get.offAllNamed(Routes.HOME);
    } on DioException catch (e) {
      errorMessage.value = _extractErrorMessage(e);
    } catch (e) {
      errorMessage.value = 'Login failed. Please try again.';
      _logger.e('Login error', error: e);
    } finally {
      isLoading.value = false;
    }
  }

  // ─── Google Sign-In ────────────────────────────────────────
  Future<void> signInWithGoogle() async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      if (!_isFirebaseReady()) {
        errorMessage.value = 'Firebase not configured.';
        isLoading.value = false;
        return;
      }

      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
      if (googleUser == null) {
        isLoading.value = false;
        return;
      }

      final GoogleSignInAuthentication googleAuth =
      await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential = await FirebaseAuth.instance.signInWithCredential(
        credential,
      );
      final idToken = await userCredential.user?.getIdToken();

      if (idToken == null) {
        errorMessage.value = 'Failed to get authentication token.';
        isLoading.value = false;
        return;
      }

      // Exchange Firebase token for JWT
      final prefs = _loadOnboardingPreferences();
      final response = await _authProvider.socialAuth(
        idToken: idToken,
        provider: 'google',
        name: googleUser.displayName,
        userName: googleUser.email.split('@')[0],
        skillLevel: prefs['skillLevel'],
        waveMin: prefs['waveMin'],
        waveMax: prefs['waveMax'],
        windTolerance: prefs['windTolerance'],
      );

      _persistAuth(response);
      _logger.i('Google sign-in successful');
      Get.offAllNamed(Routes.HOME);
    } on DioException catch (e) {
      errorMessage.value = _extractErrorMessage(e);
    } catch (e) {
      errorMessage.value = 'Google sign-in failed. Please try again.';
      _logger.e('Google sign-in error', error: e);
    } finally {
      isLoading.value = false;
    }
  }

  // ─── Apple Sign-In ─────────────────────────────────────────
  Future<void> signInWithApple() async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      if (!_isFirebaseReady()) {
        errorMessage.value = 'Firebase not configured.';
        isLoading.value = false;
        return;
      }

      final appleProvider = AppleAuthProvider()
        ..addScope('email')
        ..addScope('name');

      final userCredential = await FirebaseAuth.instance.signInWithProvider(
        appleProvider,
      );
      final idToken = await userCredential.user?.getIdToken();

      if (idToken == null) {
        errorMessage.value = 'Failed to get authentication token.';
        isLoading.value = false;
        return;
      }

      // Exchange Firebase token for WaveClubs JWT
      final prefs = _loadOnboardingPreferences();
      final response = await _authProvider.socialAuth(
        idToken: idToken,
        provider: 'apple',
        name: userCredential.user?.displayName,
        userName: userCredential.user?.email?.split('@')[0],
        skillLevel: prefs['skillLevel'],
        waveMin: prefs['waveMin'],
        waveMax: prefs['waveMax'],
        windTolerance: prefs['windTolerance'],
      );

      _persistAuth(response);
      _logger.i('Apple sign-in successful');
      Get.offAllNamed(Routes.HOME);
    } on DioException catch (e) {
      errorMessage.value = _extractErrorMessage(e);
    } catch (e) {
      errorMessage.value = 'Apple sign-in failed. Please try again.';
      _logger.e('Apple sign-in error', error: e);
    } finally {
      isLoading.value = false;
    }
  }

  // ─── Validate Session ──────────────────────────────────────
  Future<bool> validateSession() async {
    if (!isLoggedIn) return false;

    try {
      final response = await _authProvider.getCurrentUser();
      currentUser.value = WaveUser.fromJson(response);
      return true;
    } catch (e) {
      _logger.w('Session validation failed', error: e);
      _clearAuth();
      return false;
    }
  }

  // ─── Sign Out ──────────────────────────────────────────────
  Future<void> signOut() async {
    try {
      await _authProvider.logout();
      await FirebaseAuth.instance.signOut();
      await GoogleSignIn().signOut();
    } catch (e) {
      _logger.w('Remote logout failed', error: e);
    }

    _clearAuth();
    Get.offAllNamed(Routes.ONBOARDING_SIGNUP);
  }

  // ─── Helpers ───────────────────────────────────────────────

  /// Persist access token, refresh token, and user data
  void _persistAuth(Map<String, dynamic> response) {
    // Save access token
    final token = response['tokenData']?['token'];
    if (token != null) {
      box.write('custom_jwt_token', token);
    }

    print(response);

    // Save refresh token (returned by signup/login/social endpoints)
    final refreshToken = response['refreshTokenData']?['token'];
    if (refreshToken != null) {
      box.write('refresh_token', refreshToken);
    }

    // Save user data
    final userData = response['data'];
    if (userData != null) {
      currentUser.value = WaveUser.fromJson(
        Map<String, dynamic>.from(userData),
      );
      box.write('user_data', userData);
    }
  }

  void _clearAuth() {
    box.remove('custom_jwt_token');
    box.remove('refresh_token');
    box.remove('user_data');
    currentUser.value = null;
  }

  Map<String, dynamic> _loadOnboardingPreferences() {
    final data = box.read('onboarding_state');
    if (data == null) return {};
    final state = Map<String, dynamic>.from(data);
    return {
      'skillLevel': state['skillLevel'],
      'waveMin': (state['waveMin'] as num?)?.toDouble(),
      'waveMax': (state['waveMax'] as num?)?.toDouble(),
      'windTolerance': (state['windTolerance'] as num?)?.toDouble(),
    };
  }

  /// Extract a user-friendly error message from a DioException
  String _extractErrorMessage(DioException e) {
    final statusCode = e.response?.statusCode;
    final data = e.response?.data;

    if (statusCode == 403) return 'Invalid email or password.';
    if (statusCode == 409) return 'An account with this email already exists.';
    if (statusCode == 400 && data is Map && data.containsKey('message')) {
      return data['message'] ?? 'Invalid input.';
    }
    return 'Something went wrong. Please try again.';
  }

  /// Check if Firebase has been properly initialized
  bool _isFirebaseReady() {
    try {
      return Firebase.apps.isNotEmpty;
    } catch (_) {
      return false;
    }
  }



  Future<void> initApp() async{

    // Register AuthController globally so it's available everywhere

    // 1. Check if user has a stored JWT
    final bool hasToken = box.read('custom_jwt_token') != null;

    if (hasToken) {
      // 2. Validate the token with the backend
      final isValid = await validateSession();
      if (isValid) {
        Logger().i('Session valid — navigating to home');
        DataService dataService = Get.find();
        dataService.init();
        Get.offAllNamed(Routes.HOME);
        FlutterNativeSplash.remove();
        return;
      }
      // Token invalid/expired — fall through
      Logger().w('Session invalid — clearing token');
    }

    // 3. Check onboarding completion
    final bool onboardingDone = box.read('onboarding_completed') ?? false;

    if (onboardingDone) {
      Logger().i('Onboarding done — navigating to signup');
      Get.offAllNamed(Routes.LOGIN);
    } else {
      Logger().i('First launch — starting onboarding');
      Get.offAllNamed(Routes.ONBOARDING_WELCOME);
    }

    FlutterNativeSplash.remove();
  }
}