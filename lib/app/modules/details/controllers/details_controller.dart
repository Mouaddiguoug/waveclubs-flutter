import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';
import 'package:waveclubs_flutter/app/data/models/equipment_model.dart';
import 'package:waveclubs_flutter/app/data/models/surf_package_model.dart';

import '../../../data/providers/details_provider.dart';


enum DetailType { session, course, rental, camp,courseTemplate }

class DetailsController extends GetxController {
  final DetailsProvider _provider = DetailsProvider();

  late final DetailType itemType;
  late final String itemId;

  Rxn<Map<String, dynamic>> rawData = Rxn();
  Rxn<EquipmentModel> equipment = Rxn();
  Rxn<SurfPackageModel> surfPackage = Rxn();

  RxBool isLoading = true.obs;
  RxBool isBooking = false.obs;
  RxString bookingError = ''.obs;
  RxBool bookingSuccess = false.obs;

  RxString selectedGrouping = ''.obs;
  RxString selectedLevel = ''.obs;
  RxString selectedVariantId = ''.obs;

  RxInt rentalHours = 1.obs;
  RxBool rentByDay = false.obs;
  RxInt rentalDays = 1.obs;

  RxInt currentImageIndex = 0.obs;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments as Map<String, dynamic>? ?? {};
    itemType = args['type'] as DetailType? ?? DetailType.session;
    itemId = args['id'] as String? ?? '';
    _fetchData();
  }

  Future<void> _fetchData() async {
    isLoading.value = true;
    try {
      switch (itemType) {
        case DetailType.session:
          rawData.value = await _provider.fetchSession(itemId);
          break;
        case DetailType.course:
          rawData.value = await _provider.fetchCourse(itemId);
          _initCourseDefaults();
          break;
          case DetailType.courseTemplate:
          rawData.value = await _provider.fetchCourseTemplate(itemId);
          _initCourseDefaults();
          break;
        case DetailType.rental:
          equipment.value = await _provider.fetchEquipment(itemId);
          break;
        case DetailType.camp:
          surfPackage.value = await _provider.fetchPackage(itemId);
          break;
      }
    } finally {
      isLoading.value = false;
    }
  }

  void _initCourseDefaults() {
    final data = rawData.value;
    if (data == null) return;
    final groupings = (data['groupingOptions'] as List?)
        ?.map((e) => e.toString())
        .toList() ?? [];
    final levels = (data['levelOptions'] as List?)
        ?.map((e) => e.toString())
        .toList() ?? [];
    if (groupings.isNotEmpty) selectedGrouping.value = groupings.first;
    if (levels.isNotEmpty) selectedLevel.value = levels.first;
    _updateVariant();
  }

  void _updateVariant() {
    final variants = (rawData.value?['variants'] as List?) ?? [];
    for (final v in variants) {
      final vm = Map<String, dynamic>.from(v as Map);
      if (vm['grouping'] == selectedGrouping.value &&
          vm['level'] == selectedLevel.value) {
        selectedVariantId.value = vm['id']?.toString() ?? '';
        return;
      }
    }
    selectedVariantId.value = '';
  }

  void selectGrouping(String g) {
    selectedGrouping.value = g;
    _updateVariant();
  }

  void selectLevel(String l) {
    selectedLevel.value = l;
    _updateVariant();
  }

  String get title {
    switch (itemType) {
      case DetailType.session:
        return 'Surf Session';
      case DetailType.course:
        return rawData.value?['name'] ?? 'Surf Course';
        case DetailType.courseTemplate:
        return rawData.value?['name'] ?? 'Surf Course Template';
      case DetailType.rental:
        return equipment.value?.name ?? 'Equipment Rental';
      case DetailType.camp:
        return surfPackage.value?.name ?? 'Surf Camp';
    }
  }

  String get typeLabel {
    switch (itemType) {
      case DetailType.session: return 'Session';
      case DetailType.courseTemplate: return 'Course Template';
      case DetailType.course:  return 'Course';
      case DetailType.rental:  return 'Rental';
      case DetailType.camp:    return 'Camp';
    }
  }

  Color get typeColor {
    switch (itemType) {
      case DetailType.session: return const Color(0xFF0096FF);
      case DetailType.course:  return const Color(0xFF00D4AA);
      case DetailType.courseTemplate: return const Color(0xFF00D404);
      case DetailType.rental:  return const Color(0xFFFFB347);
      case DetailType.camp:    return const Color(0xFFFF6B6B);
    }
  }

  List<String> get images {
    switch (itemType) {
      case DetailType.session:
        final org = rawData.value?['organization'] as Map?;
        return (org?['images'] as List?)?.map((e) => e.toString()).toList() ?? [];
      case DetailType.courseTemplate:
      case DetailType.course:
        final imgs = rawData.value?['images'] as List?;
        if (imgs != null && imgs.isNotEmpty) {
          return imgs.map((e) => e.toString()).toList();
        }
        final org = rawData.value?['organization'] as Map?;
        return (org?['images'] as List?)?.map((e) => e.toString()).toList() ?? [];
      case DetailType.rental:
        return equipment.value?.images ?? equipment.value?.orgImages ?? [];
      case DetailType.camp:
        return surfPackage.value?.images ?? surfPackage.value?.orgImages ?? [];
    }
  }

  String get heroImage {
    final imgs = images;
    if (imgs.isNotEmpty) return imgs.first;
    return 'https://images.unsplash.com/photo-1502680390469-be75c86b636f?q=80&w=2940&auto=format&fit=crop';
  }

  Map<String, dynamic> get orgData {
    switch (itemType) {
      case DetailType.session:
      case DetailType.course:
      case DetailType.courseTemplate:
        return Map<String, dynamic>.from(
            rawData.value?['organization'] as Map? ?? {});
      case DetailType.rental:
        return equipment.value?.organization.toJson() ?? {};
      case DetailType.camp:
        return surfPackage.value?.organization.toJson() ?? {};
    }
  }

  double get displayPrice {
    switch (itemType) {
      case DetailType.session:
        return (rawData.value?['price'] as num?)?.toDouble() ?? 0;
      case DetailType.course:
      case DetailType.courseTemplate:
        if (selectedVariantId.value.isNotEmpty) {
          final variants = (rawData.value?['variants'] as List?) ?? [];
          for (final v in variants) {
            final vm = Map<String, dynamic>.from(v as Map);
            if (vm['id']?.toString() == selectedVariantId.value) {
              return (vm['price'] as num?)?.toDouble() ?? 0;
            }
          }
        }
        return (rawData.value?['price'] as num?)?.toDouble() ?? 0;
      case DetailType.rental:
        if (rentByDay.value) {
          return (equipment.value?.pricePerDay ?? 0) * rentalDays.value;
        }
        return (equipment.value?.pricePerHour ?? 0) * rentalHours.value;
      case DetailType.camp:
        return surfPackage.value?.price ?? 0;
    }
  }

  int get spotsAvailable {
    switch (itemType) {
      case DetailType.session:
        final cap = rawData.value?['capacity'] as int? ?? 0;
        final booked = rawData.value?['bookedCount'] as int? ?? 0;
        return cap - booked;
      case DetailType.course:
      case DetailType.courseTemplate:
        if (selectedVariantId.value.isNotEmpty) {
          final variants = (rawData.value?['variants'] as List?) ?? [];
          for (final v in variants) {
            final vm = Map<String, dynamic>.from(v as Map);
            if (vm['id']?.toString() == selectedVariantId.value) {
              final cap = vm['capacity'] as int? ?? 0;
              final booked = vm['bookedCount']["low"] as int? ?? 0;
              return cap - booked;
            }
          }
        }
        final cap = rawData.value?['capacity'] as int? ?? 0;
        final booked = rawData.value?['bookedCount'] as int? ?? 0;
        return cap - booked;
      case DetailType.rental:
        return equipment.value?.availableQuantity ?? 0;
      case DetailType.camp:
        return surfPackage.value?.spotsAvailable ?? 0;
    }
  }

  Future<void> book() async {
    bookingError.value = '';
    isBooking.value = true;
    try {
      final String bookType;
      switch (itemType) {
        case DetailType.session: bookType = 'session'; break;
        case DetailType.course:  bookType = 'course';  break;
        case DetailType.courseTemplate:  bookType = 'course_template';  break;
        case DetailType.rental:  bookType = 'rental';  break;
        case DetailType.camp:    bookType = 'package'; break;
      }

      final success = await _provider.bookItem(
        type: bookType,
        itemId: itemId,
        variantId: selectedVariantId.value.isNotEmpty
            ? selectedVariantId.value
            : null,
      );

      if (success) {
        bookingSuccess.value = true;
        Get.snackbar(
          'Booking Confirmed! 🤙',
          'Check your bookings tab for details.',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: const Color(0xFF0A2A3C),
          colorText: const Color(0xFF00D4AA),
          duration: const Duration(seconds: 3),
        );
      } else {
        bookingError.value = 'Booking failed. Please try again.';
      }
    } catch (e) {
      bookingError.value = 'Something went wrong. Please try again.';
    } finally {
      isBooking.value = false;
    }
  }
}