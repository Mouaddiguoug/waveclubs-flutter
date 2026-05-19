import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ionicons/ionicons.dart';
import 'package:sizer/sizer.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:waveclubs_flutter/app/constants/constant_colors.dart';
import 'package:waveclubs_flutter/app/modules/settings/controllers/settings_controller.dart';
import 'package:waveclubs_flutter/res/assets_res.dart';

import '../../../widgets/language_tile.dart';

class SettingsView extends GetView<SettingsController> {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: AppColors.bgSecondary,
      body: Column(
        children: [
          _AppBar(),
          Expanded(
            child: ListView(
              padding: EdgeInsets.fromLTRB(6.w, 1.h, 6.w, 10.h),
              children: [
                _NotificationsSection(ctrl: controller),
                SizedBox(height: 2.8.h),
                _AppPreferencesSection(ctrl: controller),
                SizedBox(height: 2.8.h),
                _PrivacySection(ctrl: controller),
                SizedBox(height: 2.8.h),
                _AccountSection(ctrl: controller),
                SizedBox(height: 2.8.h),
                _AppInfoSection(ctrl: controller),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── App Bar ─────────────────────────────────────────────────────────────────

class _AppBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(4.w, 1.5.h, 4.w, 1.h),
        child: Row(
          children: [
            GestureDetector(
              onTap: () => Get.back(),
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.06),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white12),
                ),
                child: const Icon(Ionicons.arrow_back,
                    color: Colors.white, size: 20),
              ),
            ),
            SizedBox(width: 3.w),
            Text(
              'Settings',
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 20.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Notifications ────────────────────────────────────────────────────────────

class _NotificationsSection extends StatelessWidget {
  final SettingsController ctrl;
  const _NotificationsSection({required this.ctrl});

  @override
  Widget build(BuildContext context) {
    return _Section(
      icon: Ionicons.notifications_outline,
      title: 'Notifications',
      children: [
        Obx(() => _Toggle(
          icon: Ionicons.checkmark_circle_outline,
          label: 'Booking Confirmed',
          subtitle: 'When your session is confirmed',
          value: ctrl.notifyBookingConfirmed.value,
          onChanged: ctrl.toggleNotifBookingConfirmed,
        )),
        _divider(),
        Obx(() => _Toggle(
          icon: Ionicons.alarm_outline,
          label: 'Session Reminder',
          subtitle: '2 hours before your session',
          value: ctrl.notifyBookingReminder.value,
          onChanged: ctrl.toggleNotifBookingReminder,
        )),
        _divider(),
        Obx(() => _Toggle(
          icon: Ionicons.water_outline,
          label: 'Wave Alerts',
          subtitle: 'Great surf conditions at your spots',
          value: ctrl.notifyWaveAlert.value,
          onChanged: ctrl.toggleNotifWaveAlert,
        )),
        _divider(),
        Obx(() => _Toggle(
          icon: Ionicons.calendar_outline,
          label: 'New Sessions',
          subtitle: 'New sessions from clubs you follow',
          value: ctrl.notifyNewSessions.value,
          onChanged: ctrl.toggleNotifNewSessions,
        )),
        _divider(),
        Obx(() => _Toggle(
          icon: Ionicons.pricetag_outline,
          label: 'Promotions & Offers',
          subtitle: 'Deals and discounts from WaveClubs',
          value: ctrl.notifyPromotions.value,
          onChanged: ctrl.toggleNotifPromotions,
          isLast: true,
        )),

      ],
    );
  }
}

// ─── App Preferences ─────────────────────────────────────────────────────────

class _AppPreferencesSection extends StatelessWidget {
  final SettingsController ctrl;
  const _AppPreferencesSection({required this.ctrl});

  @override
  Widget build(BuildContext context) {
    return _Section(
      icon: Ionicons.options_outline,
      title: 'Preferences',
      children: [
        Obx(() => _Toggle(
          icon: Ionicons.thermometer_outline,
          label: 'Temperature',
          subtitle: ctrl.useCelsius.value ? 'Celsius (°C)' : 'Fahrenheit (°F)',
          value: ctrl.useCelsius.value,
          onChanged: ctrl.toggleCelsius,
          toggleLabel: ctrl.useCelsius.value ? '°C' : '°F',
        )),
        _divider(),
        Obx(() => _Toggle(
          icon: Ionicons.resize_outline,
          label: 'Wave Height',
          subtitle: ctrl.useMetre.value ? 'Metres (m)' : 'Feet (ft)',
          value: ctrl.useMetre.value,
          onChanged: ctrl.toggleMetre,
          toggleLabel: ctrl.useMetre.value ? 'm' : 'ft',
        )),
        _divider(),
        Obx(() => _Toggle(
          icon: Ionicons.phone_portrait_outline,
          label: 'Haptic Feedback',
          subtitle: 'Vibration on interactions',
          value: ctrl.hapticFeedback.value,
          onChanged: ctrl.toggleHaptic,
          isLast: true,
        )),
        _divider(),
        Obx(() => LanguageTile(
          icon: Ionicons.language_outline,
          label: 'Language',
          currentValue: ctrl.currentLanguage.value,
          onTap: () => showLanguagePicker(context, ctrl),
        )),
      ],


    );
  }
}

// ─── Privacy ─────────────────────────────────────────────────────────────────

class _PrivacySection extends StatelessWidget {
  final SettingsController ctrl;
  const _PrivacySection({required this.ctrl});

  @override
  Widget build(BuildContext context) {
    return _Section(
      icon: Ionicons.shield_checkmark_outline,
      title: 'Privacy & Security',
      children: [
        Obx(() => _Toggle(
          icon: Ionicons.eye_outline,
          label: 'Share Activity',
          subtitle: 'Let others see your sessions',
          value: ctrl.shareActivity.value,
          onChanged: ctrl.toggleShareActivity,
        )),
        _divider(),
        Obx(() => _Toggle(
          icon: Ionicons.bar_chart_outline,
          label: 'Analytics',
          subtitle: 'Help improve WaveClubs',
          value: ctrl.allowAnalytics.value,
          onChanged: ctrl.toggleAnalytics,
        )),
        _divider(),
        _Tappable(
          icon: Ionicons.lock_closed_outline,
          label: 'Change Password',
          onTap: () => ctrl.comingSoon('Change Password'),
        ),
      ],
    );
  }
}


// ─── Account ─────────────────────────────────────────────────────────────────

class _AccountSection extends StatelessWidget {
  final SettingsController ctrl;
  const _AccountSection({required this.ctrl});

  @override
  Widget build(BuildContext context) {
    return _Section(
      icon: Ionicons.person_circle_outline,
      title: 'Account',
      children: [
        _divider(),
        _Tappable(
          icon: Ionicons.trash_outline,
          label: 'Delete Account',
          onTap: ctrl.showDeleteAccountDialog,
          labelColor: AppColors.accentSoftRed,
          iconColor: AppColors.accentSoftRed,
          isLast: true,
        ),
      ],
    );
  }
}

// ─── App Info ─────────────────────────────────────────────────────────────────

class _AppInfoSection extends StatelessWidget {
  final SettingsController ctrl;
  const _AppInfoSection({required this.ctrl});

  @override
  Widget build(BuildContext context) {
    return Obx(() => Container(
      padding: EdgeInsets.symmetric(vertical: 2.5.h),
      decoration: BoxDecoration(
        color: AppColors.bgCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        children: [
          // Logo / wordmark
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(AssetsRes.ICON_LOGO,height: 4.h),
              Text(
                'WaveClubs',
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          SizedBox(height: 0.8.h),
          Text(
            'Version ${ctrl.appVersion.value} (${ctrl.buildNumber.value})',
            style: GoogleFonts.poppins(
              color: Colors.white24,
              fontSize: 10.sp,
            ),
          ),
          SizedBox(height: 0.4.h),
          Text(
            '© ${DateTime.now().year} WaveClubs. All rights reserved.',
            style: GoogleFonts.poppins(
              color: Colors.white12,
              fontSize: 9.sp,
            ),
          ),
        ],
      ),
    ));
  }
}

// ─── Shared building blocks ───────────────────────────────────────────────────

class _Section extends StatelessWidget {
  final IconData icon;
  final String title;
  final List<Widget> children;

  const _Section({
    required this.icon,
    required this.title,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section header
        Padding(
          padding: EdgeInsets.only(left: 1.w, bottom: 1.2.h),
          child: Row(
            children: [
              Icon(icon, color: AppColors.accentGreen, size: 15),
              SizedBox(width: 2.w),
              Text(
                title.toUpperCase(),
                style: GoogleFonts.poppins(
                  color: Colors.white38,
                  fontSize: 9.5.sp,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.1,
                ),
              ),
            ],
          ),
        ),
        // Card
        Container(
          decoration: BoxDecoration(
            color: AppColors.bgCard,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white.withOpacity(0.05)),
          ),
          child: Column(children: children),
        ),
      ],
    );
  }
}

class _Toggle extends StatelessWidget {
  final IconData icon;
  final String label;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;
  final String? toggleLabel;
  final bool isLast;

  const _Toggle({
    required this.icon,
    required this.label,
    required this.subtitle,
    required this.value,
    required this.onChanged,
    this.toggleLabel,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.6.h),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: value
                  ? AppColors.accentGreen.withOpacity(0.12)
                  : Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              color: value ? AppColors.accentGreen : Colors.white38,
              size: 17,
            ),
          ),
          SizedBox(width: 3.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  subtitle,
                  style: GoogleFonts.poppins(
                    color: Colors.white38,
                    fontSize: 10.sp,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 2.w),
          // Custom toggle pill
          GestureDetector(
            onTap: () => onChanged(!value),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeInOut,
              width: toggleLabel != null ? 54 : 46,
              height: 26,
              decoration: BoxDecoration(
                color: value
                    ? AppColors.accentGreen
                    : Colors.white.withOpacity(0.12),
                borderRadius: BorderRadius.circular(13),
              ),
              child: Stack(
                children: [
                  // Label inside pill (for unit toggles)
                  if (toggleLabel != null)
                    Center(
                      child: Text(
                        toggleLabel!,
                        style: GoogleFonts.poppins(
                          color: value
                              ? AppColors.bgSecondary
                              : Colors.white38,
                          fontSize: 9.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  // Thumb
                  AnimatedAlign(
                    duration: const Duration(milliseconds: 220),
                    curve: Curves.easeInOut,
                    alignment: value
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: Container(
                      margin: const EdgeInsets.all(3),
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                              color: Colors.black26,
                              blurRadius: 4,
                              offset: const Offset(0, 1)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Tappable extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color? labelColor;
  final Color? iconColor;
  final bool isLast;

  const _Tappable({
    required this.icon,
    required this.label,
    required this.onTap,
    this.labelColor,
    this.iconColor,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    final iColor = iconColor ?? Colors.white38;
    final lColor = labelColor ?? Colors.white;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.8.h),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: iColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: iColor, size: 17),
            ),
            SizedBox(width: 3.w),
            Expanded(
              child: Text(
                label,
                style: GoogleFonts.poppins(
                  color: lColor,
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Icon(Ionicons.chevron_forward,
                color: Colors.white24, size: 15),
          ],
        ),
      ),
    );
  }
}

Widget _divider() => const Divider(
  height: 1,
  color: Colors.white10,
  indent: 18,
  endIndent: 18,
);

Future<void> _launchUrl(String url) async {
  final uri = Uri.parse(url);
  if (await canLaunchUrl(uri)) {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}