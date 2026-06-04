import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ionicons/ionicons.dart';

import '../../../constants/constant_colors.dart';
import '../../../data/models/booking_model.dart';
import '../../../data/providers/bookings_provider.dart';
import '../../../data/services/auth_service.dart';

class HomeController extends GetxController {
  var tabIndex = 0.obs;
  RxBool isLoading = false.obs;
  final AuthService authService = Get.find<AuthService>();
  final BookingsProvider _bookingsProvider = BookingsProvider();

  RxList<BookingModel> allBookings = <BookingModel>[].obs;
  RxString selectedFilter = 'upcoming'.obs; // upcoming | past | all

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
    fetchBookings();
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


  Color get skillColor {
    switch (skillLevel.toLowerCase()) {
      case 'beginner':
        return AppColors.accentBlue;
      case 'intermediate':
        return AppColors.accentAmber;
      case 'advanced':
        return AppColors.accentGreen;
      case 'expert':
        return AppColors.accentSoftRed;
      default:
        return AppColors.accentBlue;
    }
  }

  String get displayName => authService.currentUser.value?.name ?? 'Surfer';
  String get displayEmail => authService.currentUser.value?.email ?? '';
  String get displayUsername => authService.currentUser.value?.userName != null
      ? '@${authService.currentUser.value!.userName}'
      : '';
  String get skillLevel => authService.currentUser.value?.skillLevel ?? 'Beginner';
  String? get avatarUrl => authService.currentUser.value?.avatar;

  String get memberSince {
    final created = authService.currentUser.value?.createdAt;
    if (created == null) return 'Member';
    try {
      final d = DateTime.parse(created);
      return 'Member since ${d.year}';
    } catch (_) {
      return 'Member';
    }
  }


  Future<void> signOut() async {
    isLoading.value = true;
    await authService.signOut();
    isLoading.value = false;
  }

  void showSignOutDialog() {
    Get.dialog(
      AlertDialog(
        backgroundColor: AppColors.bgCard,
        shape:
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          'Sign Out?',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontFamily: 'Poppins',
          ),
        ),
        content: Text(
          'Are you sure you want to sign out of WaveClubs?',
          style:
          TextStyle(color: Colors.white54, fontFamily: 'Poppins'),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text(
              'Cancel',
              style: TextStyle(
                  color: Colors.white54, fontFamily: 'Poppins'),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.accentSoftRed.withOpacity(0.2),
              foregroundColor: AppColors.accentSoftRed,
              elevation: 0,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
            ),
            onPressed: () {
              Get.back();
              signOut();
            },
            child: const Text(
              'Sign Out',
              style: TextStyle(
                  fontWeight: FontWeight.w600, fontFamily: 'Poppins'),
            ),
          ),
        ],
      ),
    );
  }


  Future<void> cancelBooking(String bookingId) async {
    final success = await _bookingsProvider.cancelBooking(bookingId);
    if (success) {
      final idx = allBookings.indexWhere((b) => b.id == bookingId);
      if (idx != -1) {
        final old = allBookings[idx];
        allBookings[idx] = BookingModel(
          meta: BookingMeta(
            id: old.meta.id,
            type: old.meta.type,
            status: 'cancelled',
            totalPrice: old.meta.totalPrice,
            paymentStatus: old.meta.paymentStatus,
            createdAt: old.meta.createdAt,
          ),
          session: old.session,
          spot: old.spot,
          club: old.club,
        );
        allBookings.refresh();
      }
      Get.snackbar(
        'Booking Cancelled',
        'Your booking has been cancelled.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.bgCard,
        colorText: AppColors.accentGreen,
      );
    }
  }


  Future<void> fetchBookings() async {
    isLoading.value = true;
    try {
      final bookings = await _bookingsProvider.fetchMyBookings();
      allBookings.assignAll(bookings);
    } catch (e) {
      // handled in provider
    } finally {
      isLoading.value = false;
    }
  }

  List<BookingModel> get filteredBookings {
    switch (selectedFilter.value) {
      case 'upcoming':
        return allBookings.where((b) => b.isUpcoming).toList();
      case 'past':
        return allBookings.where((b) => b.isPast).toList();
      default:
        return allBookings.toList();
    }
  }

  int get upcomingCount =>
      allBookings.where((b) => b.isUpcoming).length;

  int get pastCount => allBookings.where((b) => b.isPast).length;

  void setFilter(String filter) {
    selectedFilter.value = filter;
  }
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
