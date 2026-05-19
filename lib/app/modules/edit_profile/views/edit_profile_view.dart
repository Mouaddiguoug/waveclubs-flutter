import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:ionicons/ionicons.dart';
import 'package:sizer/sizer.dart';
import 'package:waveclubs_flutter/app/constants/constant_colors.dart';
import 'package:waveclubs_flutter/app/modules/edit_profile/controllers/edit_profile_controller.dart';

class EditProfileView extends GetView<EditProfileController> {
  const EditProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgSecondary,
      body: Column(
        children: [
          _AppBar(controller: controller),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(6.w, 0, 6.w, 6.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 2.h),
                  _AvatarSection(controller: controller),
                  SizedBox(height: 3.5.h),
                  _sectionLabel('Personal Info'),
                  SizedBox(height: 1.5.h),
                  _PersonalInfoSection(controller: controller),
                  SizedBox(height: 3.5.h),
                  _sectionLabel('Surf Profile'),
                  SizedBox(height: 1.5.h),
                  _SkillSection(controller: controller),
                  SizedBox(height: 3.h),
                  _WaveSection(controller: controller),
                  SizedBox(height: 3.h),
                  _WindSection(controller: controller),
                  SizedBox(height: 3.h),
                  _ErrorMessage(controller: controller),
                  _SaveButton(controller: controller),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _sectionLabel(String label) {
    return Text(
      label.toUpperCase(),
      style: GoogleFonts.poppins(
        color: Colors.white24,
        fontSize: 10.sp,
        fontWeight: FontWeight.w700,
        letterSpacing: 1.2,
      ),
    );
  }
}

// ─── App Bar ────────────────────────────────────────────────────────────────

class _AppBar extends StatelessWidget {
  final EditProfileController controller;

  const _AppBar({required this.controller});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(4.w, 1.h, 4.w, 0),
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
                child: const Icon(
                  Ionicons.arrow_back,
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ),
            SizedBox(width: 3.w),
            Text(
              'Edit Profile',
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 18.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
            const Spacer(),
            // Inline save for quick access
            Obx(
              () => AnimatedOpacity(
                opacity: controller.isDirty.value ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 200),
                child: GestureDetector(
                  onTap: controller.isDirty.value
                      ? controller.saveProfile
                      : null,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.accentGreen,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: controller.isSaving.value
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(
                              color: AppColors.bgSecondary,
                              strokeWidth: 2,
                            ),
                          )
                        : Text(
                            'Save',
                            style: GoogleFonts.poppins(
                              color: AppColors.bgSecondary,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Avatar ─────────────────────────────────────────────────────────────────

class _AvatarSection extends StatelessWidget {
  final EditProfileController controller;

  const _AvatarSection({required this.controller});

  @override
  Widget build(BuildContext context) {
    final user = controller.authService.currentUser.value;
    final avatarUrl = user?.avatar;
    final initials = (user?.name?.isNotEmpty ?? false)
        ? user!.name![0].toUpperCase()
        : 'S';

    return Center(
      child: Stack(
        children: [
          Container(
            width: 88,
            height: 88,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.accentGreen, width: 2.5),
              boxShadow: [
                BoxShadow(
                  color: AppColors.accentGreen.withValues(alpha: 0.25),
                  blurRadius: 18,
                  spreadRadius: 1,
                ),
              ],
            ),
            child: Obx(()=>ClipOval(
              child: controller.pickedImage.value!=null?Image.file(
                File(controller.pickedImage.value!.path),
                fit: BoxFit.cover,
              ):avatarUrl != null && avatarUrl.isNotEmpty
                  ? CachedNetworkImage(
                      imageUrl: avatarUrl,
                      fit: BoxFit.cover,
                      placeholder: (_, __) => _fallback(initials),
                      errorWidget: (_, __, ___) => _fallback(initials),
                    )
                  : _fallback(initials),
            )),
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child: GestureDetector(
              onTap: () => controller.onImageButtonPressed(ImageSource.gallery),
              child: Container(
                padding: const EdgeInsets.all(7),
                decoration: BoxDecoration(
                  color: AppColors.accentGreen,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.bgSecondary, width: 2),
                ),
                child: const Icon(
                  Ionicons.camera_outline,
                  color: AppColors.bgSecondary,
                  size: 15,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _fallback(String initials) => Container(
    color: AppColors.bgCard,
    child: Center(
      child: Text(
        initials,
        style: GoogleFonts.poppins(
          color: AppColors.accentGreen,
          fontSize: 28.sp,
          fontWeight: FontWeight.w700,
        ),
      ),
    ),
  );
}

// ─── Personal Info ───────────────────────────────────────────────────────────

class _PersonalInfoSection extends StatelessWidget {
  final EditProfileController controller;

  const _PersonalInfoSection({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.bgCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        children: [
          _Field(
            label: 'Full Name',
            icon: Ionicons.person_outline,
            controller: controller.nameCtrl,
            hint: 'Your full name',
            inputType: TextInputType.name,
            capitalization: TextCapitalization.words,
            isFirst: true,
          ),
          _divider(),
          _Field(
            label: 'Username',
            icon: Ionicons.at_outline,
            controller: controller.userNameCtrl,
            hint: 'yourhandle',
            inputType: TextInputType.text,
          ),
          _divider(),
          _Field(
            label: 'Phone',
            icon: Ionicons.call_outline,
            controller: controller.phoneCtrl,
            hint: '+1 234 567 8900',
            inputType: TextInputType.phone,
            isLast: true,
          ),
        ],
      ),
    );
  }

  Widget _divider() => const Divider(
    height: 1,
    color: Colors.white10,
    indent: 16,
    endIndent: 16,
  );
}

class _Field extends StatelessWidget {
  final String label;
  final IconData icon;
  final TextEditingController controller;
  final String hint;
  final TextInputType inputType;
  final TextCapitalization capitalization;
  final bool isFirst;
  final bool isLast;

  const _Field({
    required this.label,
    required this.icon,
    required this.controller,
    required this.hint,
    this.inputType = TextInputType.text,
    this.capitalization = TextCapitalization.none,
    this.isFirst = false,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 0.8.h),
      child: Row(
        children: [
          Icon(icon, color: AppColors.accentGreen, size: 18),
          SizedBox(width: 3.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: GoogleFonts.poppins(
                    color: Colors.white38,
                    fontSize: 9.5.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                TextField(
                  controller: controller,
                  keyboardType: inputType,
                  textCapitalization: capitalization,
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 13.sp,
                  ),
                  decoration: InputDecoration(
                    hintText: hint,
                    hintStyle: GoogleFonts.poppins(
                      color: Colors.white24,
                      fontSize: 13.sp,
                    ),
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(vertical: 4),
                  ),
                  cursorColor: AppColors.accentGreen,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Skill Level ─────────────────────────────────────────────────────────────

class _SkillSection extends StatelessWidget {
  final EditProfileController controller;

  const _SkillSection({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppColors.bgCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Ionicons.trophy_outline,
                color: AppColors.accentGreen,
                size: 16,
              ),
              SizedBox(width: 2.w),
              Text(
                'Skill Level',
                style: GoogleFonts.poppins(
                  color: Colors.white70,
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: 2.h),
          Obx(
            () => Row(
              children: EditProfileController.skillLevels.map((level) {
                final isSelected = controller.selectedSkillLevel.value == level;
                final color = controller.skillColor(level);
                return Expanded(
                  child: GestureDetector(
                    onTap: () => controller.setSkillLevel(level),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      padding: EdgeInsets.symmetric(vertical: 1.2.h),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? color.withOpacity(0.18)
                            : Colors.white.withOpacity(0.04),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: isSelected
                              ? color.withOpacity(0.7)
                              : Colors.white12,
                          width: isSelected ? 1.5 : 1,
                        ),
                      ),
                      child: Column(
                        children: [
                          Icon(
                            _iconFor(level),
                            color: isSelected ? color : Colors.white24,
                            size: 18,
                          ),
                          SizedBox(height: 0.5.h),
                          Text(
                            _cap(level),
                            textAlign: TextAlign.center,
                            style: GoogleFonts.poppins(
                              color: isSelected ? color : Colors.white38,
                              fontSize: 9.sp,
                              fontWeight: isSelected
                                  ? FontWeight.w700
                                  : FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  IconData _iconFor(String level) {
    switch (level) {
      case 'beginner':
        return Ionicons.water_outline;
      case 'intermediate':
        return Ionicons.trending_up_outline;
      case 'advanced':
        return Ionicons.flash_outline;
      case 'expert':
        return Ionicons.star_outline;
      default:
        return Ionicons.water_outline;
    }
  }

  String _cap(String s) => s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);
}

// ─── Wave Height ─────────────────────────────────────────────────────────────

class _WaveSection extends StatelessWidget {
  final EditProfileController controller;

  const _WaveSection({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => _sliderCard(
        icon: Ionicons.water,
        title: 'Wave Height Range',
        subtitle:
            '${controller.waveMin.value.toStringAsFixed(1)} – ${controller.waveMax.value.toStringAsFixed(1)} ft',
        child: Column(
          children: [
            _labelRow(
              'Min',
              '${controller.waveMin.value.toStringAsFixed(1)} ft',
            ),
            SliderTheme(
              data: _sliderTheme(context),
              child: Slider(
                value: controller.waveMin.value,
                min: 0,
                max: 19.5,
                divisions: 39,
                onChanged: controller.setWaveMin,
              ),
            ),
            _labelRow(
              'Max',
              '${controller.waveMax.value.toStringAsFixed(1)} ft',
            ),
            SliderTheme(
              data: _sliderTheme(context),
              child: Slider(
                value: controller.waveMax.value,
                min: 0.5,
                max: 20,
                divisions: 39,
                onChanged: controller.setWaveMax,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Wind Tolerance ──────────────────────────────────────────────────────────

class _WindSection extends StatelessWidget {
  final EditProfileController controller;

  const _WindSection({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => _sliderCard(
        icon: Ionicons.partly_sunny_outline,
        title: 'Wind Tolerance',
        subtitle: '${controller.windTolerance.value.toStringAsFixed(0)} kts',
        child: Column(
          children: [
            _labelRow(
              'Tolerance',
              '${controller.windTolerance.value.toStringAsFixed(0)} kts',
            ),
            SliderTheme(
              data: _sliderTheme(context),
              child: Slider(
                value: controller.windTolerance.value,
                min: 0,
                max: 60,
                divisions: 60,
                onChanged: controller.setWindTolerance,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Shared slider helpers ───────────────────────────────────────────────────

Widget _sliderCard({
  required IconData icon,
  required String title,
  required String subtitle,
  required Widget child,
}) {
  return Container(
    padding: EdgeInsets.fromLTRB(4.w, 2.h, 4.w, 1.h),
    decoration: BoxDecoration(
      color: AppColors.bgCard,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: Colors.white.withOpacity(0.05)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(icon, color: AppColors.accentGreen, size: 16),
                SizedBox(width: 2.w),
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    color: Colors.white70,
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
              decoration: BoxDecoration(
                color: AppColors.accentGreen.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                subtitle,
                style: GoogleFonts.poppins(
                  color: AppColors.accentGreen,
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 1.h),
        child,
      ],
    ),
  );
}

Widget _labelRow(String label, String value) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(color: Colors.white38, fontSize: 10.sp),
        ),
        Text(
          value,
          style: GoogleFonts.poppins(
            color: Colors.white54,
            fontSize: 10.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    ),
  );
}

SliderThemeData _sliderTheme(BuildContext context) {
  return SliderTheme.of(context).copyWith(
    activeTrackColor: AppColors.accentGreen,
    inactiveTrackColor: Colors.white12,
    thumbColor: AppColors.accentGreen,
    overlayColor: AppColors.accentGreen.withValues(alpha: 0.15),
    trackHeight: 3,
    thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8),
  );
}

// ─── Error + Save ────────────────────────────────────────────────────────────

class _ErrorMessage extends StatelessWidget {
  final EditProfileController controller;

  const _ErrorMessage({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.errorMessage.value.isEmpty) return const SizedBox.shrink();
      return Container(
        margin: EdgeInsets.only(bottom: 2.h),
        padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.5.h),
        decoration: BoxDecoration(
          color: AppColors.accentSoftRed.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.accentSoftRed.withValues(alpha: 0.3)),
        ),
        child: Row(
          children: [
            const Icon(
              Ionicons.warning_outline,
              color: AppColors.accentSoftRed,
              size: 16,
            ),
            SizedBox(width: 2.w),
            Expanded(
              child: Text(
                controller.errorMessage.value,
                style: GoogleFonts.poppins(
                  color: AppColors.accentSoftRed,
                  fontSize: 11.sp,
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
}

class _SaveButton extends StatelessWidget {
  final EditProfileController controller;

  const _SaveButton({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        width: double.infinity,
        child: ElevatedButton(
          onPressed: (controller.isDirty.value || controller.pickedImage.value!=null) && !controller.isSaving.value
              ? controller.saveProfile
              : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: controller.isDirty.value || controller.pickedImage.value!=null
                ? AppColors.accentGreen
                : Colors.white12,
            foregroundColor: controller.isDirty.value || controller.pickedImage.value!=null
                ? AppColors.bgSecondary
                : Colors.white38,
            elevation: 0,
            padding: EdgeInsets.symmetric(vertical: 1.8.h),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          child: controller.isSaving.value
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    color: AppColors.bgSecondary,
                    strokeWidth: 2,
                  ),
                )
              : Text(
                  'Save Changes',
                  style: GoogleFonts.poppins(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
        ),
      ),
    );
  }
}
