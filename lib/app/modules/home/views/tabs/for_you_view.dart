import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ionicons/ionicons.dart';
import 'package:sizer/sizer.dart';
import 'package:waveclubs_flutter/app/modules/home/controllers/home_controller.dart';

import 'package:waveclubs_flutter/app/constants/constant_colors.dart';
import '../../../../../res/assets_res.dart';
import '../../../../data/services/data_service.dart';
import '../../../../widgets/cards/category_item_card.dart';
import '../../../../widgets/header.dart';

class ForYouView extends GetView<HomeController> {
  const ForYouView({super.key});

  @override
  Widget build(BuildContext context) {
    DataService dataService = Get.find();
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),
          Expanded(
            child: Obx(() {
              // Replace 'favoriteItems' with your actual list in DataService
              if (dataService.categoryItems.isEmpty) {
                return _buildEmptyState();
              }

              return GridView.builder(
                padding: EdgeInsets.fromLTRB(5.w, 2.h, 5.w, 12.h),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 1, // Single column list for detailed view
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.85,
                ),
                itemCount: dataService.categoryItems.length,
                itemBuilder: (context, index) {
                  return CategoryItemCard(
                    item: dataService.categoryItems[index],
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}

Widget _buildHeader() {
  return Header(
    title: 'My Favorites',
    subtitle: Text(
            'Your saved sessions and surf spots',
        style: GoogleFonts.poppins(color: Colors.white38, fontSize: 14.sp),
      ),

  );
}



Widget _buildEmptyState() {
  return Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: EdgeInsets.all(6.w),
          decoration: BoxDecoration(
            color: AppColors.bgCard,
            shape: BoxShape.circle,
          ),
          child: Icon(
            Ionicons.heart_dislike_outline,
            color: Colors.white24,
            size: 40.sp,
          ),
        ),
        SizedBox(height: 3.h),
        Text(
          'No favorites yet',
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 15.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 1.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Text(
            'Explore sessions and tap the heart icon to save them here.',
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              color: Colors.white38,
              fontSize: 11.sp,
            ),
          ),
        ),
        SizedBox(height: 4.h),
        ElevatedButton(
          onPressed: () => Get.back(), // Or navigate to Explore
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.accentGreen,
            foregroundColor: AppColors.bgSecondary,
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 1.5.h),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
          ),
          child: Text(
            'Start Exploring',
            style: GoogleFonts.poppins(fontWeight: FontWeight.w700),
          ),
        ),
      ],
    ),
  );
}