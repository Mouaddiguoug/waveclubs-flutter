import 'package:flutter/material.dart';
import 'package:flutter_floating_bottom_bar/flutter_floating_bottom_bar.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ionicons/ionicons.dart';
import 'package:sizer/sizer.dart';

import '../modules/explore/views/explore_screen.dart';

class BottomBarScreen extends StatefulWidget {
  const BottomBarScreen({super.key});

  @override
  State<BottomBarScreen> createState() => _BottomBarScreenState();
}

class _BottomBarScreenState extends State<BottomBarScreen> {
  int _currentIndex = 0;

  final List<_BottomBarItem> _items = const [
    _BottomBarItem(
      icon: Ionicons.compass_outline,
      activeIcon: Ionicons.compass,
      label: 'Explore',
    ),
    _BottomBarItem(
      icon: Ionicons.calendar_outline,
      activeIcon: Ionicons.calendar,
      label: 'Bookings',
    ),
    _BottomBarItem(
      icon: Ionicons.heart_outline,
      activeIcon: Ionicons.heart,
      label: 'For You',
    ),
    _BottomBarItem(
      icon: Ionicons.person_outline,
      activeIcon: Ionicons.person,
      label: 'Profile',
    ),
  ];

  Widget _buildTab(int index) {
    final item = _items[index];
    final isActive = _currentIndex == index;

    return GestureDetector(
      onTap: () => setState(() => _currentIndex = index),
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 20.w,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isActive ? item.activeIcon : item.icon,
              color: isActive ? const Color(0xFF00D4AA) : Colors.white38,
              size: 26,
            ),
            SizedBox(height: 0.5.h),
            Text(
              item.label,
              style: GoogleFonts.poppins(
                color: isActive ? const Color(0xFF00D4AA) : Colors.white38,
                fontSize: 12.sp,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPageContent(int index) {
    switch (index) {
      case 0:
        return const ExploreScreen();
      case 1:
        return _buildPlaceholderPage('Bookings', Ionicons.calendar_outline);
      case 2:
        return _buildPlaceholderPage('For You', Ionicons.heart_outline);
      case 3:
        return _buildPlaceholderPage('Profile', Ionicons.person_outline);
      default:
        return _buildPlaceholderPage('Explore', Ionicons.compass_outline);
    }
  }

  Widget _buildPlaceholderPage(String title, IconData icon) {
    return ListView(
      padding: EdgeInsets.symmetric(horizontal: 6.w),
      children: [
        SizedBox(height: 15.h),
        Icon(icon, color: Colors.white12, size: 80),
        SizedBox(height: 2.h),
        Text(
          title,
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(
            color: Colors.white24,
            fontSize: 20.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: 1.h),
        Text(
          'Coming soon',
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(
            color: Colors.white12,
            fontSize: 14.sp,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF051923),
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
            color: const Color(0xFF0A2A3C),
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        scrollBehavior: const BottomBarScrollBehavior(hideOnScroll: false),
        showIcon: false,
        body: _buildPageContent(_currentIndex),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 2.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(_items.length, (index) => _buildTab(index)),
          ),
        ),
      ),
    );
  }
}

class _BottomBarItem {
  final IconData icon;
  final IconData activeIcon;
  final String label;

  const _BottomBarItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
  });
}
