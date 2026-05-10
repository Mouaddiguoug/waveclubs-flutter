import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ionicons/ionicons.dart';
import 'package:sizer/sizer.dart';
import 'package:waveclubs_flutter/app/modules/home/controllers/home_controller.dart';

class ProfileView extends GetView<HomeController> {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF051923),
      body: Obx(() => CustomScrollView(
        slivers: [
          _buildSliverHeader(),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 6.w),
              child: Column(
                children: [
                  SizedBox(height:1.5.h),
                  _buildStatsRow(),
                  _buildSurfPreferences(),
                  SizedBox(height: 1.5.h),
                  _buildMenuSection(),
                  SizedBox(height: 3.h),
                  _buildSignOutButton(),
                  SizedBox(height: 16.h),
                ],
              ),
            ),
          ),
        ],
      )),
    );
  }

  Widget _buildSliverHeader() {
    return SliverToBoxAdapter(
      child: Stack(
        children: [
          // Background gradient
          Container(
            height: 25.h,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF0A3A52),
                  Color(0xFF051923),
                ],
              ),
            ),
          ),
          // Wave decoration
          Positioned(
            right: -20,
            top: -20,
            child: Opacity(
              opacity: 0.06,
              child: Icon(
                Ionicons.water,
                size: 160,
                color: const Color(0xFF00D4AA),
              ),
            ),
          ),
          // Content
          Padding(
            padding: EdgeInsets.fromLTRB(6.w, 5.h, 6.w, 3.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Profile',
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 22.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        // Edit profile — placeholder
                        Get.snackbar(
                          'Edit Profile',
                          'Coming soon!',
                          snackPosition: SnackPosition.BOTTOM,
                          backgroundColor: const Color(0xFF0A2A3C),
                          colorText: Colors.white70,
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.07),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.white12),
                        ),
                        child: const Icon(
                          Ionicons.pencil_outline,
                          color: Colors.white54,
                          size: 18,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 2.5.h),
                Row(
                  children: [
                    _buildAvatar(),
                    SizedBox(width: 4.w),
                    Expanded(child: _buildUserInfo()),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAvatar() {
    final avatarUrl = controller.avatarUrl;
    return Container(
      width: 72,
      height: 72,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0xFF00D4AA), width: 2.5),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF00D4AA).withOpacity(0.25),
            blurRadius: 14,
            spreadRadius: 1,
          ),
        ],
      ),
      child: ClipOval(
        child: avatarUrl != null && avatarUrl.isNotEmpty
            ? CachedNetworkImage(
          imageUrl: avatarUrl,
          fit: BoxFit.cover,
          placeholder: (_, __) => _avatarFallback(),
          errorWidget: (_, __, ___) => _avatarFallback(),
        )
            : _avatarFallback(),
      ),
    );
  }

  Widget _avatarFallback() {
    return Container(
      color: const Color(0xFF0A2A3C),
      child: Center(
        child: Text(
          controller.displayName.isNotEmpty
              ? controller.displayName[0].toUpperCase()
              : 'S',
          style: GoogleFonts.poppins(
            color: const Color(0xFF00D4AA),
            fontSize: 24.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }

  Widget _buildUserInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          controller.displayName,
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 16.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
        if (controller.displayUsername.isNotEmpty) ...[
          SizedBox(height: 0.3.h),
          Text(
            controller.displayUsername,
            style: GoogleFonts.poppins(
              color: Colors.white38,
              fontSize: 12.sp,
            ),
          ),
        ],
        SizedBox(height: 0.8.h),
        Row(
          children: [
            Container(
              padding:
              const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
              decoration: BoxDecoration(
                color: controller.skillColor.withOpacity(0.15),
                borderRadius: BorderRadius.circular(20),
                border:
                Border.all(color: controller.skillColor.withOpacity(0.4)),
              ),
              child: Text(
                controller.skillLevel,
                style: GoogleFonts.poppins(
                  color: controller.skillColor,
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            SizedBox(width: 2.w),
            Text(
              controller.memberSince,
              style: GoogleFonts.poppins(
                color: Colors.white24,
                fontSize: 10.sp,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStatsRow() {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 2.h),
      decoration: BoxDecoration(
        color: const Color(0xFF0A2A3C),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _statItem('0', 'Sessions'),
          _verticalDivider(),
          _statItem('0', 'Courses'),
          _verticalDivider(),
          _statItem(
            controller.authService.currentUser.value?.subscriptionStatus?.toLowerCase() ==
                'active'
                ? 'Pro'
                : 'Free',
            'Plan',
            highlight: controller.authService.currentUser.value?.subscriptionStatus
                ?.toLowerCase() ==
                'active',
          ),
        ],
      ),
    );
  }

  Widget _statItem(String value, String label, {bool highlight = false}) {
    return Column(
      children: [
        Text(
          value,
          style: GoogleFonts.poppins(
            color: highlight ? const Color(0xFF00D4AA) : Colors.white,
            fontSize: 16.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(
          label,
          style: GoogleFonts.poppins(
            color: Colors.white38,
            fontSize: 10.sp,
          ),
        ),
      ],
    );
  }

  Widget _verticalDivider() {
    return Container(width: 1, height: 36, color: Colors.white10);
  }

  Widget _buildSurfPreferences() {
    final waveMin = controller.authService.currentUser.value?.waveMin;
    final waveMax = controller.authService.currentUser.value?.waveMax;
    final wind = controller.authService.currentUser.value?.windTolerance;
    final hasPrefs = waveMin != null || waveMax != null || wind != null;

    if (!hasPrefs) return const SizedBox.shrink();

    return _sectionCard(
      title: 'Surf Preferences',
      icon: Ionicons.water_outline,
      children: [
        if (waveMin != null && waveMax != null)
          _preferenceRow(
            icon: Ionicons.trending_up_outline,
            label: 'Wave Height',
            value: '${waveMin.toStringAsFixed(0)} – ${waveMax.toStringAsFixed(0)} ft',
          ),
        if (wind != null)
          _preferenceRow(
            icon: Ionicons.partly_sunny_outline,
            label: 'Wind Tolerance',
            value: '${wind.toStringAsFixed(0)} kts',
          ),
      ],
    );
  }

  Widget _sectionCard({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF0A2A3C),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(4.w, 2.h, 4.w, 1.h),
            child: Row(
              children: [
                Icon(icon, color: const Color(0xFF00D4AA), size: 16),
                SizedBox(width: 2.w),
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    color: Colors.white70,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.3,
                  ),
                ),
              ],
            ),
          ),
          const Divider(color: Colors.white10, height: 1),
          ...children,
        ],
      ),
    );
  }

  Widget _preferenceRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.5.h),
      child: Row(
        children: [
          Icon(icon, color: Colors.white38, size: 16),
          SizedBox(width: 3.w),
          Expanded(
            child: Text(
              label,
              style: GoogleFonts.poppins(color: Colors.white54, fontSize: 12.sp),
            ),
          ),
          Text(
            value,
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuSection() {
    final items = [
      _MenuItem(
        icon: Ionicons.notifications_outline,
        label: 'Notifications',
        onTap: () => _comingSoon('Notifications'),
      ),
      _MenuItem(
        icon: Ionicons.card_outline,
        label: 'Payment Methods',
        onTap: () => _comingSoon('Payment Methods'),
      ),
      _MenuItem(
        icon: Ionicons.shield_checkmark_outline,
        label: 'Privacy & Security',
        onTap: () => _comingSoon('Privacy & Security'),
      ),
      _MenuItem(
        icon: Ionicons.language,
        label: 'Language',
        onTap: () => _comingSoon('Help & Support'),
      ),
      _MenuItem(
        icon: Ionicons.help_circle_outline,
        label: 'Help & Support',
        onTap: () => _comingSoon('Help & Support'),
      ),
      _MenuItem(
        icon: Ionicons.information_circle_outline,
        label: 'About WaveClubs',
        onTap: () => _comingSoon('About WaveClubs'),
      ),
      _MenuItem(
        icon: Ionicons.trash,
        label: 'Delete Account',
        color: Colors.red,
        onTap: () => _comingSoon('Delete Account'),
      ),
    ];

    return _sectionCard(
      title: 'Settings',
      icon: Ionicons.settings_outline,
      children: items
          .map((item) => _buildMenuRow(item))
          .toList(),
    );
  }

  Widget _buildMenuRow(_MenuItem item) {
    return InkWell(
      onTap: item.onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.8.h),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(7),
              decoration: BoxDecoration(
                color: item.color?.withOpacity(0.08) ?? Colors.white.withOpacity(0.05),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(item.icon, color:item.color ?? Colors.white24, size: 18),
            ),
            SizedBox(width: 3.w),
            Expanded(
              child: Text(
                item.label,
                style: GoogleFonts.poppins(
                  color: item.color ?? Colors.white70,
                  fontSize: 13.sp,
                ),
              ),
            ),
            Icon(
              Ionicons.chevron_forward,
              color: Colors.white24,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSignOutButton() {
    return GestureDetector(
      onTap: controller.showSignOutDialog,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 1.8.h),
        decoration: BoxDecoration(
          color: const Color(0xFFFF6B6B).withOpacity(0.08),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: const Color(0xFFFF6B6B).withOpacity(0.2),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Ionicons.log_out_outline,
              color: Color(0xFFFF6B6B),
              size: 18,
            ),
            SizedBox(width: 2.w),
            Text(
              'Sign Out',
              style: GoogleFonts.poppins(
                color: const Color(0xFFFF6B6B),
                fontSize: 13.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _comingSoon(String feature) {
    Get.snackbar(
      feature,
      'Coming soon!',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFF0A2A3C),
      colorText: Colors.white70,
      duration: const Duration(seconds: 2),
    );
  }
}


class _MenuItem {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color? color;

  const _MenuItem({
    required this.icon,
    required this.label,
    required this.onTap,
    this.color,
  });
}
