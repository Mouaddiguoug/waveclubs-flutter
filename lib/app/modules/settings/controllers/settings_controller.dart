import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:waveclubs_flutter/app/constants/constant_colors.dart';



import '../../../data/services/auth_service.dart';class SettingsController extends GetxController {
  final GetStorage _box = GetStorage();
  final AuthService _authService = Get.find<AuthService>();

  final currentLanguage = 'English'.obs;

  void changeLanguage(String lang) {
    currentLanguage.value = lang;
    // TODO: Add your localization update logic here (e.g., Get.updateLocale)
    Get.back(); // Close the bottom sheet
  }
  // ── Notification prefs ────────────────────────────────────
  RxBool notifyBookingConfirmed = true.obs;
  RxBool notifyBookingReminder = true.obs;
  RxBool notifyWaveAlert = false.obs;
  RxBool notifyPromotions = false.obs;
  RxBool notifyNewSessions = true.obs;

  // ── App prefs ─────────────────────────────────────────────
  RxBool useCelsius = false.obs;      // false = Fahrenheit, true = Celsius
  RxBool useMetre = false.obs;        // false = feet, true = metres
  RxBool darkMode = true.obs;         // always dark for now, just reactive
  RxBool hapticFeedback = true.obs;

  // ── Privacy ───────────────────────────────────────────────
  RxBool shareActivity = false.obs;
  RxBool allowAnalytics = true.obs;

  // ── App info ──────────────────────────────────────────────
  RxString appVersion = ''.obs;
  RxString buildNumber = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _loadPrefs();
    _loadAppInfo();
  }

  void _loadPrefs() {
    notifyBookingConfirmed.value = _box.read('notif_booking_confirmed') ?? true;
    notifyBookingReminder.value  = _box.read('notif_booking_reminder')  ?? true;
    notifyWaveAlert.value        = _box.read('notif_wave_alert')        ?? false;
    notifyPromotions.value       = _box.read('notif_promotions')        ?? false;
    notifyNewSessions.value      = _box.read('notif_new_sessions')      ?? true;

    useCelsius.value      = _box.read('pref_celsius')      ?? false;
    useMetre.value        = _box.read('pref_metre')        ?? false;
    hapticFeedback.value  = _box.read('pref_haptic')       ?? true;
    shareActivity.value   = _box.read('priv_share')        ?? false;
    allowAnalytics.value  = _box.read('priv_analytics')    ?? true;
  }

  Future<void> _loadAppInfo() async {
    try {
      final info = await PackageInfo.fromPlatform();
      appVersion.value  = info.version;
      buildNumber.value = info.buildNumber;
    } catch (_) {
      appVersion.value  = '1.0.0';
      buildNumber.value = '1';
    }
  }

  // ── Toggle helpers ────────────────────────────────────────

  void toggleNotifBookingConfirmed(bool v) {
    notifyBookingConfirmed.value = v;
    _box.write('notif_booking_confirmed', v);
  }

  void toggleNotifBookingReminder(bool v) {
    notifyBookingReminder.value = v;
    _box.write('notif_booking_reminder', v);
  }

  void toggleNotifWaveAlert(bool v) {
    notifyWaveAlert.value = v;
    _box.write('notif_wave_alert', v);
  }

  void toggleNotifPromotions(bool v) {
    notifyPromotions.value = v;
    _box.write('notif_promotions', v);
  }

  void toggleNotifNewSessions(bool v) {
    notifyNewSessions.value = v;
    _box.write('notif_new_sessions', v);
  }

  void toggleCelsius(bool v) {
    useCelsius.value = v;
    _box.write('pref_celsius', v);
  }

  void toggleMetre(bool v) {
    useMetre.value = v;
    _box.write('pref_metre', v);
  }

  void toggleHaptic(bool v) {
    hapticFeedback.value = v;
    _box.write('pref_haptic', v);
  }

  void toggleShareActivity(bool v) {
    shareActivity.value = v;
    _box.write('priv_share', v);
  }

  void toggleAnalytics(bool v) {
    allowAnalytics.value = v;
    _box.write('priv_analytics', v);
  }

  // ── Dialogs ───────────────────────────────────────────────

  void showDeleteAccountDialog() {
    Get.dialog(
      AlertDialog(
        backgroundColor: AppColors.bgCard,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          'Delete Account',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontFamily: 'Poppins',
          ),
        ),
        content: Text(
          'This will permanently delete your account, all bookings, and personal data. This cannot be undone.',
          style: TextStyle(color: Colors.white54, fontFamily: 'Poppins', height: 1.5),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text('Cancel',
                style: TextStyle(color: Colors.white54, fontFamily: 'Poppins')),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.accentSoftRed.withOpacity(0.2),
              foregroundColor: AppColors.accentSoftRed,
              elevation: 0,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
            ),
            onPressed: () {
              Get.back();
              // TODO: call delete account API
              Get.snackbar('Coming Soon', 'Account deletion will be available soon.',
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: AppColors.bgCard,
                  colorText: Colors.white70);
            },
            child: Text('Delete',
                style: TextStyle(
                    fontWeight: FontWeight.w700, fontFamily: 'Poppins')),
          ),
        ],
      ),
    );
  }

  void showSignOutDialog() {
    Get.dialog(
      AlertDialog(
        backgroundColor: AppColors.bgCard,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('Sign Out?',
            style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontFamily: 'Poppins')),
        content: Text('Are you sure you want to sign out of WaveClubs?',
            style: TextStyle(color: Colors.white54, fontFamily: 'Poppins')),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text('Cancel',
                style:
                TextStyle(color: Colors.white54, fontFamily: 'Poppins')),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.accentSoftRed.withOpacity(0.2),
              foregroundColor: AppColors.accentSoftRed,
              elevation: 0,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
            ),
            onPressed: () {
              Get.back();
              _authService.signOut();
            },
            child: Text('Sign Out',
                style: TextStyle(
                    fontWeight: FontWeight.w700, fontFamily: 'Poppins')),
          ),
        ],
      ),
    );
  }

  void comingSoon(String feature) {
    Get.snackbar(
      feature,
      'Coming soon!',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.bgCard,
      colorText: Colors.white70,
      duration: const Duration(seconds: 2),
    );
  }
}