import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ionicons/ionicons.dart';
import 'package:sizer/sizer.dart';
import 'package:waveclubs_flutter/app/constants/constant_colors.dart';
import 'package:waveclubs_flutter/res/assets_res.dart';

import '../../../../widgets/default_button.dart';
import '../../controllers/onboarding_controller.dart';

class PreferencesScreen extends StatefulWidget {
  const PreferencesScreen({super.key});

  @override
  State<PreferencesScreen> createState() => _PreferencesScreenState();
}

class _PreferencesScreenState extends State<PreferencesScreen> {
  final OnboardingController controller = Get.find<OnboardingController>();
  RangeValues _waveRange = const RangeValues(2.0, 6.0);
  double _windTolerance = 15.0;

  Widget _buildSliderSection({
    required IconData icon,
    required String label,
    required String value,
    required Widget slider,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.5.h),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 25.sp,
                height: 25.sp,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(14.sp),
                ),
                child: Center(
                  child: Icon(icon, color: Colors.white70, size: 22),
                ),
              ),
              SizedBox(width: 4.w),
              Expanded(
                child: Text(
                  label,
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.3,
                  ),
                ),
              ),
              Text(
                value,
                style: GoogleFonts.poppins(
                  color: Colors.white54,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          SizedBox(height: 2.h),
          slider,
        ],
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
                      const TextSpan(text: "Your\n"),
                      TextSpan(
                        text: "Preferences",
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
                  "FINE-TUNE by telling us your ideal conditions.",
                  style: GoogleFonts.poppins(
                    color: Colors.white54,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    height: 1.5,
                  ),
                ),
              ),
              SizedBox(height: 4.h),
              // Sliders
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 4.w),
                child: Column(
                  children: [
                    _buildSliderSection(
                      icon: Ionicons.resize_outline,
                      label: "Wave Height",
                      value:
                          "${_waveRange.start.toInt()}-${_waveRange.end.toInt()}+ ft",
                      slider: SliderTheme(
                        data: SliderThemeData(
                          activeTrackColor: Colors.white,
                          inactiveTrackColor: Colors.white12,
                          thumbColor: Colors.white,
                          overlayColor: Colors.white24,
                          padding: EdgeInsets.zero,
                          trackHeight: 3,
                          rangeThumbShape: const RoundRangeSliderThumbShape(
                            enabledThumbRadius: 7,
                          ),
                        ),
                        child: RangeSlider(
                          values: _waveRange,
                          min: 0,
                          max: 15,
                          divisions: 15,
                          onChanged: (values) {
                            setState(() => _waveRange = values);
                          },
                        ),
                      ),
                    ),
                    SizedBox(height: 2.h),
                    _buildSliderSection(
                      icon: Ionicons.speedometer_outline,
                      label: "Max Wind",
                      value: "${_windTolerance.toInt()} mph",
                      slider: SliderTheme(
                        data: SliderThemeData(
                          activeTrackColor: Colors.white,
                          inactiveTrackColor: Colors.white12,
                          thumbColor: Colors.white,
                          overlayColor: Colors.white24,
                          trackHeight: 3,
                          padding: EdgeInsets.zero,
                          thumbShape: const RoundSliderThumbShape(
                            enabledThumbRadius: 7,
                          ),
                        ),
                        child: Slider(
                          value: _windTolerance,
                          min: 0,
                          max: 30,
                          divisions: 30,
                          onChanged: (value) {
                            setState(() => _windTolerance = value);
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              // Continue button
              Center(
                child: DefaultButton(
                  text: "CONTINUE",
                  onPress: () {
                    controller.setPreferences(
                      _waveRange.start,
                      _waveRange.end,
                      _windTolerance,
                    );
                  },
                  background: Colors.white,
                  textColor: AppColors.bgSecondary,
                  width: 85.w,
                  height: 6.h,
                  borderRadius: BorderRadius.circular(16),
                  borderWidth: 0,
                ),
              ),
              SizedBox(height: 1.h),
              Center(
                child: TextButton(
                  onPressed: controller.skipPreferences,
                  child: Text(
                    "Skip",
                    style: GoogleFonts.poppins(
                      color: Colors.white54,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w400,
                      letterSpacing: 2.0,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 3.h),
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
