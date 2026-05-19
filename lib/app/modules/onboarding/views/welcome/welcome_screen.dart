import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:logger/logger.dart';
import 'package:sizer/sizer.dart';
import 'package:waveclubs_flutter/app/constants/constant_colors.dart';
import 'package:waveclubs_flutter/app/routes/app_pages.dart';
import '../../../../../res/assets_res.dart';
import '../../../../widgets/default_button.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgSecondary,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Image.asset(
              AssetsRes.WELCOME_SCREEN,
              width: 100.w,
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            top: 2.h,
            left: -3.w,
            right: 70.w,
            child: Image.asset(AssetsRes.ICON_LOGO, width: 100.w),
          ),
          Positioned(
            bottom: 4.h,
            left: 0,
            right: 0,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "Find Your Next\nSurf Session",
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 25.sp,
                    fontWeight: FontWeight.w700,
                    height: 1.25,
                    letterSpacing: -0.5,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 2.h),
                Text(
                  "Book lessons, camps, and\nsurf experiences anywhere.",
                  style: GoogleFonts.poppins(
                    color: Colors.white70,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400,
                    height: 1.6,
                    letterSpacing: 2.5,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 4.h),
                DefaultButton(
                  text: "GET STARTED",
                  onPress: () => Get.toNamed(Routes.ONBOARDING_LOCATION),
                  background: Colors.white,
                  textColor: AppColors.bgSecondary,
                  width: 85.w,
                  height: 6.h,
                  borderRadius: BorderRadius.circular(16),
                  borderWidth: 0,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
