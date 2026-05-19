import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:ionicons/ionicons.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';
import 'package:waveclubs_flutter/app/constants/constant_colors.dart';

import '../../../../../res/assets_res.dart';
import '../../controllers/onboarding_controller.dart';

class SkillScreen extends GetView<OnboardingController> {
  const SkillScreen({super.key});

  static final _skills = [
    {
      'title': 'Beginner',
      'subtitle': "I'm learning to pop up\nand ride whitewater.",
      'icon': Ionicons.water_outline,
    },
    {
      'title': 'Intermediate',
      'subtitle': "I can catch green waves\nand do basic turns.",
      'icon': Ionicons.boat_outline,
    },
    {
      'title': 'Advanced',
      'subtitle': "I'm comfortable in\noverhead conditions.",
      'icon': Ionicons.flash_outline,
    },
  ];

  Widget _buildSkillCard(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
  ) {
    return GestureDetector(
      onTap: () => controller.setSkillLevel(title.toLowerCase()),
      child: Container(
        margin: EdgeInsets.only(bottom: 1.5.h),
        padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.5.h),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.06),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Container(
              width: 32.sp,
              height: 32.sp,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(14.sp),
              ),
              child: Center(child: Icon(icon, color: Colors.white70, size: 25)),
            ),
            SizedBox(width: 4.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.3,
                    ),
                  ),
                  SizedBox(height: 0.5.h),
                  Text(
                    subtitle,
                    style: GoogleFonts.poppins(
                      color: Colors.white54,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      height: 1.4,
                      letterSpacing: 1.5,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              color: Colors.white24,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgSecondary,
      body: Stack(
        children: [
          Positioned(
            top: 2.h,
            left: 0,
            child: Image.asset(AssetsRes.COLOR_SHARP_LEFT, width: 100.w),
          ),
          Positioned(
            top: 0.h,
            right: 0,
            child: Image.asset(AssetsRes.COLOR_SHARP_RIGHT, width: 100.w),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 14.h),
              // Title
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 6.w),
                child: RichText(
                  text: TextSpan(
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 25.sp,
                      fontWeight: FontWeight.w700,
                      height: 1.25,
                      letterSpacing: -0.5,
                    ),
                    children: [
                      const TextSpan(text: "What's Your\n"),
                      TextSpan(
                        text: "Skill Level",
                        style: GoogleFonts.poppins(
                          color: AppColors.accentGreen,
                          fontSize: 25.sp,
                          fontWeight: FontWeight.w700,
                          height: 1.25,
                          letterSpacing: -0.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 1.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 6.w),
                child: Text(
                  "Helps us recommend the\nright sessions for you.",
                  style: GoogleFonts.poppins(
                    color: Colors.white54,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    height: 1.5,
                  ),
                ),
              ),
              SizedBox(height: 3.h),
              // Skill cards
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 6.w),
                child: Column(
                  children: _skills
                      .map(
                        (s) => _buildSkillCard(
                          context,
                          s['title'] as String,
                          s['subtitle'] as String,
                          s['icon'] as IconData,
                        ),
                      )
                      .toList(),
                ),
              ),
            ],
          ),
          // Back button
          Positioned(
            top: 6.h,
            left: 4.w,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20.sp),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                child: GestureDetector(
                  onTap: () => Get.back(),
                  child: Container(
                    width: 30.sp,
                    height: 30.sp,
                    decoration: BoxDecoration(
                      color: AppColors.bgSecondary.withValues(alpha: .7),
                      borderRadius: BorderRadius.circular(20.sp),
                    ),
                    child: Center(
                      child: Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: Colors.white,
                        size: 16,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
