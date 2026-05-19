import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ionicons/ionicons.dart';
import 'package:sizer/sizer.dart';
import 'package:waveclubs_flutter/app/constants/constant_colors.dart';
import 'package:waveclubs_flutter/app/modules/home/controllers/home_controller.dart';
import 'package:waveclubs_flutter/app/widgets/header.dart';

import '../../../../routes/app_pages.dart';

class ProfileView extends GetView<HomeController> {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Header(
                title: 'Profile',
                subtitle: Text(
                  'Manage your account, preferences and wave activity.',
                  style: GoogleFonts.poppins(color: Colors.white38, fontSize: 14.sp),
                ),

              ),
              SizedBox(height: 2.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 6.w),
                child: Column(
                  children: [
                    _buildProfileCard(),
                    SizedBox(height: 3.h),
                    _buildFirstGroup(),
                    SizedBox(height: 2.h),
                    _buildSecondGroup(),
                    SizedBox(height: 2.h),
                    _buildThirdGroup(),
                    SizedBox(height: 4.h),
                    _buildLogOutButton(),
                    SizedBox(height: 10.h),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
  }

  Widget _buildProfileCard() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.5.h),
      decoration: BoxDecoration(
        color: AppColors.bgCard,
        borderRadius: BorderRadius.circular(20),
      ),
      child: GestureDetector(
        onTap: ()=>Get.toNamed(Routes.EDIT_PROFILE),
        child: Row(
          children: [
            _buildAvatar(),
            SizedBox(width: 4.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Obx(
                    () => Text(
                      controller.displayName.isEmpty
                          ? 'User Name'
                          : controller.displayName,
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  SizedBox(height: 0.3.h),
                  Obx(
                    () => Text(
                      controller.displayUsername.isEmpty
                          ? '@username'
                          : controller.displayUsername,
                      style: GoogleFonts.poppins(
                        color: Colors.white54,
                        fontSize: 14.sp,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Ionicons.chevron_forward, color: Colors.white54, size: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatar() {
    return Obx(() {
      final avatarUrl = controller.avatarUrl;
      return Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.accentGreen.withOpacity(0.2),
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
    });
  }

  Widget _avatarFallback() {
    return Center(
      child: Text(
        controller.displayName.isNotEmpty
            ? controller.displayName[0].toUpperCase()
            : 'S',
        style: GoogleFonts.poppins(
          color: AppColors.accentGreen,
          fontSize: 18.sp,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget _buildFirstGroup() {
    return _buildGroupCard([

      _SettingsItem(
        icon: Ionicons.options_outline,
        title: 'General settings',
        onTap: () => Get.toNamed(Routes.SETTINGS),
      ),
    ]);
  }

  Widget _buildSecondGroup() {
    return _buildGroupCard([
      _SettingsItem(
        icon: Ionicons.location_outline,
        title: 'My Clubs & Spots',
        onTap: () => _comingSoon('My Clubs & Spots'),
      ),
      _SettingsItem(
        icon: Ionicons.people_outline,
        title: 'My Contacts',
        onTap: () => _comingSoon('My Contacts'),
      ),
      _SettingsItem(
        icon: Ionicons.share_social_outline, // NEW
        title: 'Invite Friends',
        onTap: () => _comingSoon('Invite Friends'),
      ),

    ]);
  }

  Widget _buildThirdGroup() {
    return _buildGroupCard([
      _SettingsItem(
        icon: Ionicons.star_outline,
        title: 'Rate WaveClubs',
        onTap: () => _comingSoon('Rate WaveClubs'),
      ),
      _SettingsItem(
        icon: Ionicons.chatbubble_ellipses_outline,
        title: 'Contact Support',
        onTap: () => _comingSoon('Contact Support'),
      ),
      _SettingsItem(
        icon: Ionicons.help_circle_outline,
        title: 'FAQ',
        onTap: () => _comingSoon('FAQ'),
      ),
      _SettingsItem(
        icon: Ionicons.information_circle_outline,
        title: 'Terms of service',
        onTap: () => _comingSoon('Terms of service'),
      ),
      _SettingsItem(
        icon: Ionicons.lock_closed_outline, // NEW
        title: 'Privacy Policy',
        onTap: () => _comingSoon('Privacy Policy'),
      ),
      _SettingsItem(
        icon: Ionicons.shield_checkmark_outline,
        title: 'User policy',
        onTap: () => _comingSoon('User policy'),
      ),
    ]);
  }

  Widget _buildGroupCard(List<_SettingsItem> items) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.bgCard,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: items.asMap().entries.map((entry) {
          int idx = entry.key;
          _SettingsItem item = entry.value;
          return Column(
            children: [
              InkWell(
                onTap: item.onTap,
                borderRadius: BorderRadius.circular(20),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 4.w,
                    vertical: 1.8.h,
                  ),
                  child: Row(
                    children: [
                      Icon(item.icon, color: Colors.white54, size: 22),
                      SizedBox(width: 4.w),
                      Expanded(
                        child: Text(
                          item.title,
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                      if (item.trailing != null)
                        item.trailing!
                      else
                        const Icon(
                          Ionicons.chevron_forward,
                          color: Colors.white54,
                          size: 20,
                        ),
                    ],
                  ),
                ),
              ),
              if (idx < items.length - 1)
                Divider(
                  color: Colors.white.withOpacity(0.05),
                  height: 1,
                  indent: 14.w,
                  endIndent: 4.w,
                ),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget _buildLogOutButton() {
    return GestureDetector(
      onTap: controller.showSignOutDialog,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 2.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Ionicons.log_out_outline,
              color: AppColors.accentRed,
              size: 22,
            ),
            SizedBox(width: 2.w),
            Text(
              'Log Out',
              style: GoogleFonts.poppins(
                color: AppColors.accentRed,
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
      backgroundColor: AppColors.bgCard,
      colorText: Colors.white70,
      duration: const Duration(seconds: 2),
    );
  }
}

class _SettingsItem {
  final IconData icon;
  final String title;
  final Widget? trailing;
  final VoidCallback? onTap;

  _SettingsItem({
    required this.icon,
    required this.title,
    this.trailing,
    this.onTap,
  });
}
