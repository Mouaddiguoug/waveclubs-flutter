import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ionicons/ionicons.dart';
import 'package:logger/logger.dart';
import 'package:sizer/sizer.dart';
import '../../../../res/assets_res.dart';
import '../explore_controller.dart';
import '../../../widgets/cards/recommendation_card.dart';
import '../../../widgets/cards/category_item_card.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  // Initialize the controller
  late final ExploreController controller;

  @override
  void initState() {
    super.initState();
    // Ensure controller is registered
    controller = Get.put(ExploreController());
  }

  void _showLocationBottomSheet(BuildContext context, ExploreController ctrl) {
    Get.bottomSheet(
      Container(
        padding: EdgeInsets.symmetric(vertical: 2.h, horizontal: 5.w),
        decoration: const BoxDecoration(
          color: Color(0xFF051923),
          borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.white24,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            SizedBox(height: 3.h),
            Text(
              'Select Location',
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 2.h),
            Flexible(
              child: ListView.separated(
                shrinkWrap: true,
                itemCount: ctrl.availableLocations.length,
                separatorBuilder: (_, __) =>
                    const Divider(color: Colors.white10),
                itemBuilder: (context, index) {
                  final location = ctrl.availableLocations[index];
                  final isSelected = location == ctrl.selectedLocation;
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      location,
                      style: GoogleFonts.poppins(
                        color: isSelected
                            ? const Color(0xFF00D4AA)
                            : Colors.white,
                        fontSize: 14.sp,
                      ),
                    ),
                    trailing: isSelected
                        ? const Icon(
                            Ionicons.checkmark,
                            color: Color(0xFF00D4AA),
                          )
                        : null,
                    onTap: () {
                      ctrl.setLocation(location);
                      Get.back();
                    },
                  );
                },
              ),
            ),
            SizedBox(height: 2.h),
          ],
        ),
      ),
      isScrollControlled: true,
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
              SizedBox(height: 7.h),

              // Header Row: Greeting & Location + Notification Icon
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 5.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GetBuilder<ExploreController>(
                          builder: (ctrl) {
                            return Text(
                              'Hello, ${ctrl.userFirstName}!',
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontSize: 20.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            );
                          },
                        ),
                        SizedBox(height: 0.5.h),
                        GetBuilder<ExploreController>(
                          builder: (ctrl) {
                            return GestureDetector(
                              onTap: () =>
                                  _showLocationBottomSheet(context, ctrl),
                              behavior: HitTestBehavior.opaque,
                              child: Row(
                                children: [
                                  Icon(
                                    Ionicons.location_outline,
                                    color: const Color(0xFF00D4AA),
                                    size: 14.sp,
                                  ),
                                  SizedBox(width: 1.w),
                                  Text(
                                    ctrl.selectedLocation,
                                    style: GoogleFonts.poppins(
                                      color: Colors.white70,
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                  SizedBox(width: 1.w),
                                  Icon(
                                    Ionicons.chevron_down,
                                    color: Colors.white70,
                                    size: 12.sp,
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFF0A2A3C),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white10),
                      ),
                      padding: EdgeInsets.all(3.w),
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Icon(
                            Ionicons.notifications_outline,
                            color: Colors.white,
                            size: 18.sp,
                          ),
                          Positioned(
                            right: 0,
                            top: 0,
                            child: Container(
                              width: 8,
                              height: 8,
                              decoration: const BoxDecoration(
                                color: Color(
                                  0xFF00D4AA,
                                ), // Using WaveClubs accent color for dot
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 3.h),

              // Search Bar & Filter Button Row
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 5.w),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFF0A2A3C),
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(color: Colors.white10),
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: 4.w,
                          vertical: 1.5.h,
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Ionicons.search_outline,
                              color: Colors.white54,
                              size: 16.sp,
                            ),
                            SizedBox(width: 2.w),
                            Expanded(
                              child: TextField(
                                style: GoogleFonts.poppins(
                                  color: Colors.white,
                                  fontSize: 13.sp,
                                ),
                                decoration: InputDecoration(
                                  hintText: 'Search sessions or spots...',
                                  hintStyle: GoogleFonts.poppins(
                                    color: Colors.white54,
                                    fontSize: 13.sp,
                                  ),
                                  border: InputBorder.none,
                                  isDense: true,
                                  contentPadding: EdgeInsets.zero,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: 3.w),
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFF0A2A3C),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white10),
                      ),
                      padding: EdgeInsets.all(3.w),
                      child: Icon(
                        Ionicons.options_outline,
                        color: Colors.white,
                        size: 18.sp,
                      ),
                    ),
                  ],
                ),
              ),

              // Main Content Area
              Expanded(
                child: GetBuilder<ExploreController>(
                  builder: (ctrl) {
                    return ListView(
                      padding: const EdgeInsets.only(top: 24, bottom: 100),
                      children: [
                        _buildRecommendationsSection(ctrl),
                        _buildCategoriesSection(ctrl),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRecommendationsSection(ExploreController ctrl) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 5.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Recommended For You',
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(
                  foregroundColor: const Color(0xFF00D4AA),
                  padding: EdgeInsets.zero,
                  minimumSize: const Size(0, 0),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text(
                  'See All',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 250,
          child: Builder(
            builder: (context) {
              if (ctrl.isLoadingRecommendations) {
                return const Center(
                  child: CircularProgressIndicator(color: Color(0xFF00D4AA)),
                );
              }

              if (ctrl.recommendedItems.isEmpty) {
                return Center(
                  child: Text(
                    'No recommendations found for this location.',
                    style: GoogleFonts.poppins(color: Colors.white54),
                  ),
                );
              }

              return Padding(
                padding: EdgeInsets.only(left: 5.w),
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: ctrl.recommendedItems.length,
                  itemBuilder: (context, index) {
                    final item = ctrl.recommendedItems[index];
                    return RecommendationCard(item: item);
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildCategoriesSection(ExploreController ctrl) {
    if (ctrl.isLoadingCategories) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 40),
        child: Center(
          child: CircularProgressIndicator(color: Color(0xFF00D4AA)),
        ),
      );
    }

    if (ctrl.categories.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 32),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 5.w),
          child: Text(
            'Explore Categories',
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 16),
        // Pills
        SizedBox(
          height: 40,
          child: ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: 5.w),
            scrollDirection: Axis.horizontal,
            itemCount: ctrl.categories.length,
            separatorBuilder: (context, index) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final category = ctrl.categories[index];
              final isSelected = ctrl.selectedCategoryId.value == category.id;
              final catColor = _parseColor(category.color);

              return GestureDetector(
                onTap: () => ctrl.setCategory(category.id),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? catColor.withOpacity(0.2)
                        : const Color(0xFF0A2A3C),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: isSelected
                          ? catColor.withOpacity(0.5)
                          : Colors.white10,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        _getCategoryIcon(category.icon),
                        size: 16,
                        color: isSelected ? catColor : Colors.white54,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        category.title,
                        style: GoogleFonts.poppins(
                          color: isSelected ? catColor : Colors.white54,
                          fontSize: 12,
                          fontWeight: isSelected
                              ? FontWeight.w600
                              : FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 24),
        // Grid
        Builder(
          builder: (context) {
            if (ctrl.isLoadingCategoryItems) {
              return const Padding(
                padding: EdgeInsets.symmetric(vertical: 40),
                child: Center(
                  child: CircularProgressIndicator(color: Color(0xFF00D4AA)),
                ),
              );
            }

            if (ctrl.categoryItems.isEmpty) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 40),
                child: Center(
                  child: Text(
                    'No items found in this category.',
                    style: GoogleFonts.poppins(color: Colors.white54),
                  ),
                ),
              );
            }

            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 5.w),
              child: GridView.builder(
                shrinkWrap: true,
                padding: EdgeInsets.zero,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 1,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.85,
                ),
                itemCount: ctrl.categoryItems.length,
                itemBuilder: (context, index) {
                  Logger().i(ctrl.categoryItems[index]);
                  return CategoryItemCard(item: ctrl.categoryItems[index]);
                },
              ),
            );
          },
        ),
      ],
    );
  }

  IconData _getCategoryIcon(String iconName) {
    switch (iconName) {
      case 'school':
        return Icons.school_outlined;
      case 'water':
        return Icons.water_drop_outlined;
      case 'holiday_village':
        return Icons.holiday_village_outlined;
      case 'surfing':
        return Icons.surfing_outlined;
      case 'directions_boat':
        return Icons.directions_boat_outlined;
      default:
        return Icons.category_outlined;
    }
  }

  Color _parseColor(String hexString) {
    try {
      final hex = hexString.replaceFirst('#', '');
      return Color(int.parse('ff$hex', radix: 16));
    } catch (_) {
      return const Color(0xFF00D4AA);
    }
  }
}
