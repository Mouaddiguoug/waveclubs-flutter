// ─── Language Tile ────────────────────────────────────────────────────────────

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ionicons/ionicons.dart';
import 'package:sizer/sizer.dart';
import 'package:waveclubs_flutter/app/constants/constant_colors.dart';

import '../modules/settings/controllers/settings_controller.dart';

class LanguageTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String currentValue;
  final VoidCallback onTap;

  const LanguageTile({super.key,
    required this.icon,
    required this.label,
    required this.currentValue,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.8.h),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white38.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: Colors.white38, size: 17),
            ),
            SizedBox(width: 3.w),
            Expanded(
              child: Text(
                label,
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Text(
              currentValue,
              style: GoogleFonts.poppins(
                color: Colors.white38,
                fontSize: 11.sp,
              ),
            ),
            SizedBox(width: 2.w),
            const Icon(Ionicons.chevron_forward, color: Colors.white24, size: 15),
          ],
        ),
      ),
    );
  }
}

// ─── Language Bottom Sheet ────────────────────────────────────────────────────

void showLanguagePicker(BuildContext context, SettingsController ctrl) {
  Get.bottomSheet(
    Container(
      padding: EdgeInsets.symmetric(vertical: 2.h, horizontal: 4.w),
      decoration: const BoxDecoration(
        color: AppColors.bgCard, // Matching your card background
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Drag handle
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.white24,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          SizedBox(height: 2.h),
          Text(
            'Select Language',
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 2.h),
          _LanguageOption(title: 'English', ctrl: ctrl),
          _divider(),
          _LanguageOption(title: 'French', ctrl: ctrl),
          _divider(),
          _LanguageOption(title: 'Arabic', ctrl: ctrl),
          SizedBox(height: 2.h), // Safe spacing at bottom
        ],
      ),
    ),
    isScrollControlled: true,
  );
}


Widget _divider() => const Divider(
  height: 1,
  color: Colors.white10,
  indent: 18,
  endIndent: 18,
);

class _LanguageOption extends StatelessWidget {
  final String title;
  final SettingsController ctrl;

  const _LanguageOption({required this.title, required this.ctrl});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isSelected = ctrl.currentLanguage.value == title;
      return ListTile(
        onTap: () => ctrl.changeLanguage(title),
        contentPadding: EdgeInsets.symmetric(horizontal: 2.w),
        title: Text(
          title,
          style: GoogleFonts.poppins(
            color: isSelected ? AppColors.accentGreen : Colors.white,
            fontSize: 12.sp,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
        trailing: isSelected
            ? const Icon(Ionicons.checkmark_circle, color: AppColors.accentGreen)
            : null,
      );
    });
  }
}