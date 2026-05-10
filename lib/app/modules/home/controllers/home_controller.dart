import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ionicons/ionicons.dart';

class HomeController extends GetxController {
  var tabIndex = 0.obs;

  PageController tabPageController = PageController(initialPage: 0);

  @override
  void onInit() {
    super.onInit();

    tabIndex.listen(
      (value) => tabPageController.animateToPage(
        value,
        duration: Duration(milliseconds: 200),
        curve: Curves.ease,
      ),
    );
  }

  final List<BottomBarItem> bottomBarItems = const [
    BottomBarItem(
      icon: Ionicons.compass_outline,
      activeIcon: Ionicons.compass,
      label: 'Explore',
    ),
    BottomBarItem(
      icon: Ionicons.calendar_outline,
      activeIcon: Ionicons.calendar,
      label: 'Bookings',
    ),
    BottomBarItem(
      icon: Ionicons.heart_outline,
      activeIcon: Ionicons.heart,
      label: 'For You',
    ),
    BottomBarItem(
      icon: Ionicons.person_outline,
      activeIcon: Ionicons.person,
      label: 'Profile',
    ),
  ];
}

class BottomBarItem {
  final IconData icon;
  final IconData activeIcon;
  final String label;

  const BottomBarItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
  });
}
