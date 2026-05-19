import 'package:flutter/material.dart';
import 'package:flutter_floating_bottom_bar/flutter_floating_bottom_bar.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';
import 'package:waveclubs_flutter/app/modules/home/controllers/home_controller.dart';
import 'package:waveclubs_flutter/app/modules/home/views/tabs/bookings_view.dart';
import 'package:waveclubs_flutter/app/modules/home/views/tabs/for_you_view.dart';
import 'package:waveclubs_flutter/app/modules/home/views/tabs/profile_view.dart';

import 'package:waveclubs_flutter/app/constants/constant_colors.dart';
import 'tabs/explore_view.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});


  Widget _buildTab(int index) {
    final item = controller.bottomBarItems[index];

    return GestureDetector(
      onTap: () => controller.tabIndex(index),
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 20.w,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Obx(()=>Icon(
              controller.tabIndex.value==index ? item.activeIcon : item.icon,
              color: controller.tabIndex.value==index ? AppColors.accentGreen : Colors.white38,
              size: 26,
            )),
            SizedBox(height: 0.5.h),
            Obx(()=>Text(
              item.label,
              style: GoogleFonts.poppins(
                color: controller.tabIndex.value==index ? AppColors.accentGreen : Colors.white38,
                fontSize: 12.sp,
                fontWeight: controller.tabIndex.value==index ? FontWeight.w600 : FontWeight.w400,
              ),
            )),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgSecondary,
      body: BottomBar(
        layout: BottomBarLayout(
          width: 90.w,
          offset: 10,
          borderRadius: BorderRadius.circular(50),
          alignment: Alignment.bottomCenter,
          fit: StackFit.expand,
          respectSafeArea: true,
        ),
        theme: BottomBarThemeData(
          barDecoration: BoxDecoration(
            color: AppColors.bgCard,
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        scrollBehavior: const BottomBarScrollBehavior(hideOnScroll: false),
        showIcon: false,
        body: PageView(controller: controller.tabPageController,physics: NeverScrollableScrollPhysics(),children: [
          ExploreView(),
          BookingsView(),
          ForYouView(),
          ProfileView()
        ],),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 2.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(controller.bottomBarItems.length, (index) => _buildTab(index)),
          ),
        ),
      ),
    );
  }
}
