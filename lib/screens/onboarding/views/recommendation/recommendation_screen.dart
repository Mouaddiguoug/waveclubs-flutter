import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ionicons/ionicons.dart';
import 'package:sizer/sizer.dart';
import 'package:waveclubs_flutter/res/images_res.dart';
import 'package:waveclubs_flutter/routes/paths.dart';
import 'package:waveclubs_flutter/screens/onboarding/onboarding_controller.dart';
import 'package:waveclubs_flutter/data/models/lesson.dart';
import 'package:waveclubs_flutter/widgets/default_button.dart';

class RecommendationScreen extends StatefulWidget {
  const RecommendationScreen({super.key});

  @override
  State<RecommendationScreen> createState() => _RecommendationScreenState();
}

class _RecommendationScreenState extends State<RecommendationScreen> {
  final OnboardingController controller = Get.find<OnboardingController>();
  String _selectedFilter = 'All';

  final List<String> _filters = ['All', 'Beginner', 'Intermediate', 'Advanced'];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.fetchRecommendations();
    });
  }

  List<Lesson> get _filteredLessons {
    if (_selectedFilter == 'All') return controller.recommendations;
    return controller.recommendations
        .where((l) => l.level?.toLowerCase() == _selectedFilter.toLowerCase())
        .toList();
  }

  Widget _buildFilterChip(String label) {
    final isSelected = _selectedFilter == label;
    return GestureDetector(
      onTap: () => setState(() => _selectedFilter = label),
      child: Container(
        margin: EdgeInsets.only(right: 2.w),
        padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color.fromARGB(255, 105, 190, 246)
              : Colors.white.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(25),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (label == 'All')
              Padding(
                padding: EdgeInsets.only(right: 1.5.w),
                child: Icon(
                  Ionicons.flame_outline,
                  size: 14,
                  color: isSelected ? const Color(0xFF051923) : Colors.white70,
                ),
              ),
            if (label == 'Beginner')
              Padding(
                padding: EdgeInsets.only(right: 1.5.w),
                child: Icon(
                  Ionicons.water_outline,
                  size: 14,
                  color: isSelected ? const Color(0xFF051923) : Colors.white70,
                ),
              ),
            if (label == 'Intermediate')
              Padding(
                padding: EdgeInsets.only(right: 1.5.w),
                child: Icon(
                  Ionicons.boat_outline,
                  size: 14,
                  color: isSelected ? const Color(0xFF051923) : Colors.white70,
                ),
              ),
            if (label == 'Advanced')
              Padding(
                padding: EdgeInsets.only(right: 1.5.w),
                child: Icon(
                  Ionicons.flash_outline,
                  size: 14,
                  color: isSelected ? const Color(0xFF051923) : Colors.white70,
                ),
              ),
            Text(
              label,
              style: GoogleFonts.poppins(
                color: isSelected ? const Color(0xFF051923) : Colors.white70,
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLessonCard(Lesson lesson) {
    final image = lesson.organization?.images?.isNotEmpty == true
        ? lesson.organization!.images!.first
        : null;
    final price = lesson.lowestVariantPrice ?? lesson.price;

    return Container(
      width: 72.w,
      margin: EdgeInsets.only(right: 4.w),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image with rating and favorite
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
                child: image != null
                    ? Image.network(
                        image,
                        height: 18.h,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          height: 18.h,
                          color: Colors.white10,
                          child: Center(
                            child: Icon(
                              Ionicons.image_outline,
                              color: Colors.white24,
                              size: 40,
                            ),
                          ),
                        ),
                      )
                    : Container(
                        height: 18.h,
                        color: Colors.white10,
                        child: Center(
                          child: Icon(
                            Ionicons.image_outline,
                            color: Colors.white24,
                            size: 40,
                          ),
                        ),
                      ),
              ),
              // Rating badge
              Positioned(
                top: 1.2.h,
                left: 3.w,
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 2.5.w,
                    vertical: 0.5.h,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF051923).withValues(alpha: 0.75),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Ionicons.star, color: Colors.amber, size: 17),
                      SizedBox(width: 1.w),
                      Text(
                        "4.8",
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // Favorite button
              Positioned(
                top: 1.2.h,
                right: 3.w,
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: const Color(0xFF051923).withValues(alpha: 0.75),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Ionicons.heart_outline,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
              ),
            ],
          ),
          // Content
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 3.5.w, vertical: 1.5.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Organization name
                Text(
                  lesson.organization?.name ?? lesson.name ?? 'Surf Lesson',
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.3,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 0.5.h),
                // Location
                Row(
                  children: [
                    Icon(
                      Ionicons.location_outline,
                      color: Colors.white54,
                      size: 17,
                    ),
                    SizedBox(width: 1.w),
                    Text(
                      '${lesson.organization?.city ?? '--'}, ${lesson.organization?.country ?? '--'}',
                      style: GoogleFonts.poppins(
                        color: Colors.white54,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 1.h),
                // Level · Duration · Price
                Row(
                  children: [
                    Icon(
                      Ionicons.stats_chart_outline,
                      color: Colors.white38,
                      size: 17,
                    ),
                    SizedBox(width: 1.w),
                    Text(
                      lesson.level?.capitalize ?? 'All Levels',
                      style: GoogleFonts.poppins(
                        color: Colors.white54,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 1.5.w),
                      child: Text('·', style: TextStyle(color: Colors.white38)),
                    ),
                    Icon(
                      Ionicons.time_outline,
                      color: Colors.white38,
                      size: 17,
                    ),
                    SizedBox(width: 1.w),
                    Text(
                      '${lesson.durationHours ?? '--'}h Session',
                      style: GoogleFonts.poppins(
                        color: Colors.white54,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '€${price?.toStringAsFixed(0) ?? '--'}',
                      style: GoogleFonts.poppins(
                        color: const Color(0xFF00D4AA),
                        fontSize: 17.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Spacer(),
          // View Details button
          Padding(
            padding: EdgeInsets.only(left: 3.5.w, right: 3.5.w, bottom: 1.5.h),
            child: SizedBox(
              width: double.infinity,
              height: 5.h,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 105, 190, 246),
                  foregroundColor: const Color(0xFF051923),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  elevation: 0,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "View Details",
                      style: GoogleFonts.poppins(
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 6.w),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 4.h),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.06),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            Icon(Ionicons.search_outline, color: Colors.white24, size: 40),
            SizedBox(height: 2.h),
            Text(
              "No lessons available\nright now.",
              style: GoogleFonts.poppins(
                color: Colors.white38,
                fontSize: 15.sp,
                fontWeight: FontWeight.w400,
                height: 1.6,
                letterSpacing: 2.0,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 2.h),
            Text(
              "Your preferences are saved!",
              style: GoogleFonts.poppins(
                color: Colors.white54,
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF051923),
      body: Stack(
        children: [
          Positioned(
            top: 2.h,
            left: 0,
            child: Image.asset(ImagesRes.COLOR_SHARP_LEFT, width: 100.w),
          ),
          Positioned(
            top: 0.h,
            right: 0,
            child: Image.asset(ImagesRes.COLOR_SHARP_RIGHT, width: 100.w),
          ),
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 8.h),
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
                        const TextSpan(text: "Best Sessions\nFor "),
                        TextSpan(
                          text: "You",
                          style: GoogleFonts.poppins(
                            color: const Color.fromARGB(255, 105, 190, 246),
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
                    "Curated surf experiences\njust for your style.",
                    style: GoogleFonts.poppins(
                      color: Colors.white54,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      height: 1.5,
                    ),
                  ),
                ),
                SizedBox(height: 2.5.h),
                // Filter chips
                SizedBox(
                  height: 5.h,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.symmetric(horizontal: 6.w),
                    children: _filters.map((f) => _buildFilterChip(f)).toList(),
                  ),
                ),
                SizedBox(height: 2.5.h),
                // Lesson cards
                SizedBox(
                  height: 38.h,
                  child: Obx(() {
                    if (controller.isLoadingRecommendations.value) {
                      return Center(
                        child: SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        ),
                      );
                    }

                    final lessons = _filteredLessons;

                    if (lessons.isEmpty) {
                      return _buildEmptyState();
                    }

                    return ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: EdgeInsets.symmetric(horizontal: 6.w),
                      itemCount: lessons.length,
                      itemBuilder: (context, index) {
                        return _buildLessonCard(lessons[index]);
                      },
                    );
                  }),
                ),
                Spacer(),
                Center(
                  child: DefaultButton(
                    text: "CONTINUE",
                    onPress: () => controller.completeOnboarding(),
                    background: Colors.white,
                    textColor: const Color(0xFF051923),
                    width: 85.w,
                    height: 6.h,
                    borderRadius: BorderRadius.circular(16),
                    borderWidth: 0,
                  ),
                ),
                SizedBox(height: 3.h),
              ],
            ),
          ),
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
                      color: const Color(0xFF051923).withValues(alpha: .7),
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
