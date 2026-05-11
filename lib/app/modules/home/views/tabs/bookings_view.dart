import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:ionicons/ionicons.dart';
import 'package:sizer/sizer.dart';
import 'package:waveclubs_flutter/app/modules/home/controllers/home_controller.dart';

import '../../../../data/models/booking.dart';

class BookingsView extends GetView<HomeController> {
  const BookingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF051923),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            SizedBox(height: 1.5.h),
            _buildFilterTabs(),
            SizedBox(height: 1.h),
            Expanded(child: _buildBookingsList()),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: EdgeInsets.fromLTRB(6.w, 3.h, 6.w, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'My Bookings',
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 22.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 0.4.h),
          Obx(() => Text(
            '${controller.allBookings.length} total reservation${controller.allBookings.length == 1 ? '' : 's'}',
            style: GoogleFonts.poppins(
              color: Colors.white38,
              fontSize: 12.sp,
            ),
          )),
        ],
      ),
    );
  }

  Widget _buildFilterTabs() {
    return Obx(() {
      final filters = [
        ('upcoming', 'Upcoming', controller.upcomingCount),
        ('past', 'Past', controller.pastCount),
        ('all', 'All', controller.allBookings.length),
      ];
      return Container(
        margin: EdgeInsets.symmetric(horizontal: 6.w),
        decoration: BoxDecoration(
          color: const Color(0xFF0A2A3C),
          borderRadius: BorderRadius.circular(14),
        ),
        padding: const EdgeInsets.all(4),
        child: Row(
          children: filters.map((f) {
            final isSelected = controller.selectedFilter.value == f.$1;
            return Expanded(
              child: GestureDetector(
                onTap: () => controller.setFilter(f.$1),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: EdgeInsets.symmetric(vertical: 1.2.h),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? const Color(0xFF00D4AA)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Text(
                        f.$2,
                        style: GoogleFonts.poppins(
                          color: isSelected
                              ? const Color(0xFF051923)
                              : Colors.white54,
                          fontSize: 11.sp,
                          fontWeight: isSelected
                              ? FontWeight.w700
                              : FontWeight.w400,
                        ),
                      ),
                      Text(
                        '${f.$3}',
                        style: GoogleFonts.poppins(
                          color: isSelected
                              ? const Color(0xFF051923).withOpacity(0.6)
                              : Colors.white24,
                          fontSize: 9.sp,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      );
    });
  }

  Widget _buildBookingsList() {
    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(
          child: CircularProgressIndicator(
            color: Color(0xFF00D4AA),
            strokeWidth: 2,
          ),
        );
      }

      final bookings = controller.filteredBookings;

      if (bookings.isEmpty) return _buildEmptyState();

      return RefreshIndicator(
        onRefresh: controller.fetchBookings,
        color: const Color(0xFF00D4AA),
        backgroundColor: const Color(0xFF0A2A3C),
        child: ListView.builder(
          padding: EdgeInsets.fromLTRB(6.w, 1.h, 6.w, 16.h),
          itemCount: bookings.length,
          itemBuilder: (context, index) =>
              _BookingCard(booking: bookings[index]),
        ),
      );
    });
  }

  Widget _buildEmptyState() {
    return Obx(() => Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Ionicons.calendar_outline,
              color: Colors.white12, size: 64),
          SizedBox(height: 2.h),
          Text(
            controller.selectedFilter.value == 'upcoming'
                ? 'No upcoming bookings'
                : controller.selectedFilter.value == 'past'
                ? 'No past bookings'
                : 'No bookings yet',
            style: GoogleFonts.poppins(
              color: Colors.white24,
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 1.h),
          Text(
            'Your surf sessions will appear here',
            style: GoogleFonts.poppins(
                color: Colors.white12, fontSize: 12.sp),
          ),
        ],
      ),
    ));
  }
}

// ─────────────────────────────────────────────────────────────────────────────

class _BookingCard extends GetView<HomeController> {
  final Booking booking;

  const _BookingCard({required this.booking});

  Color get _statusColor {
    switch (booking.status?.toLowerCase()) {
      case 'confirmed':
        return const Color(0xFF00D4AA);
      case 'pending':
        return const Color(0xFFFFB347);
      case 'cancelled':
        return const Color(0xFFFF6B6B);
      case 'completed':
        return Colors.white38;
      default:
        return Colors.white38;
    }
  }

  Color get _paymentColor {
    switch (booking.paymentStatus?.toLowerCase()) {
      case 'paid':
      case 'card':
        return const Color(0xFF00D4AA);
      case 'cash':
        return const Color(0xFFFFB347);
      default:
        return Colors.white38;
    }
  }

  IconData get _paymentIcon {
    switch (booking.paymentStatus?.toLowerCase()) {
      case 'cash':
        return Ionicons.cash_outline;
      case 'card':
      case 'paid':
        return Ionicons.card_outline;
      default:
        return Ionicons.wallet_outline;
    }
  }

  bool get _isCancelled => booking.status?.toLowerCase() == 'cancelled';

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 2.h),
      decoration: BoxDecoration(
        color: const Color(0xFF0A2A3C),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: _isCancelled
              ? Colors.white10
              : const Color(0xFF00D4AA).withOpacity(0.08),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildImageBanner(),
          _buildDetails(context),
        ],
      ),
    );
  }

  Widget _buildImageBanner() {
    return Stack(
      children: [
        ClipRRect(
          borderRadius:
          const BorderRadius.vertical(top: Radius.circular(20)),
          child: CachedNetworkImage(
            imageUrl: booking.imageUrl,
            height: 14.h,
            width: double.infinity,
            fit: BoxFit.cover,
            color: _isCancelled ? Colors.black54 : null,
            colorBlendMode:
            _isCancelled ? BlendMode.darken : BlendMode.dst,
            placeholder: (_, __) => Container(
              color: const Color(0xFF051923),
              child: const Center(
                child: CircularProgressIndicator(
                    color: Color(0xFF00D4AA), strokeWidth: 1.5),
              ),
            ),
            errorWidget: (_, __, ___) => Container(
              height: 14.h,
              color: const Color(0xFF051923),
              child: const Icon(Ionicons.image_outline,
                  color: Colors.white12, size: 36),
            ),
          ),
        ),
        // Club name badge (bottom-left)
        if (booking.club?.name != null)
          Positioned(
            bottom: 10,
            left: 12,
            child: _badge(
              icon: Ionicons.business_outline,
              label: booking.club!.name!,
              bg: const Color(0xFF051923).withOpacity(0.85),
            ),
          ),
        // Status badge (top-right)
        Positioned(
          top: 10,
          right: 12,
          child: Container(
            padding:
            const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: _statusColor.withOpacity(0.15),
              border:
              Border.all(color: _statusColor.withOpacity(0.45)),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              (booking.status ?? 'unknown').toUpperCase(),
              style: GoogleFonts.poppins(
                color: _statusColor,
                fontSize: 9.sp,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.8,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDetails(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title row
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: const Color(0xFF00D4AA).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Ionicons.water_outline,
                        color: Color(0xFF00D4AA), size: 12),
                    const SizedBox(width: 4),
                    Text(
                      'Surf Session',
                      style: GoogleFonts.poppins(
                        color: const Color(0xFF00D4AA),
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: 1.2.h),

          // Spot name
          if (booking.spot?.name != null)
            Row(
              children: [
                const Icon(Ionicons.location_outline,
                    size: 14, color: Colors.white54),
                const SizedBox(width: 5),
                Text(
                  booking.spot!.name!,
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (booking.spot?.type != null) ...[
                  const SizedBox(width: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 7, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.06),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      booking.spot!.type!,
                      style: GoogleFonts.poppins(
                          color: Colors.white38, fontSize: 9.sp),
                    ),
                  ),
                ],
              ],
            ),

          SizedBox(height: 1.5.h),

          // Date & time chips
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              if (booking.formattedSessionDate.isNotEmpty)
                _infoChip(
                    icon: Ionicons.calendar_outline,
                    label: booking.formattedSessionDate),
              if (booking.session?.timeRange.isNotEmpty ?? false)
                _infoChip(
                    icon: Ionicons.time_outline,
                    label: booking.session!.timeRange),
            ],
          ),

          SizedBox(height: 1.5.h),

          // Price row + payment method + cancel button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  if (booking.totalPrice != null)
                    Text(
                      '\$${booking.totalPrice!.toStringAsFixed(2)}',
                      style: GoogleFonts.poppins(
                        color: const Color(0xFF00D4AA),
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  if (booking.paymentStatus != null) ...[
                    SizedBox(width: 2.w),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: _paymentColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                            color: _paymentColor.withOpacity(0.3)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(_paymentIcon,
                              size: 12, color: _paymentColor),
                          const SizedBox(width: 4),
                          Text(
                            booking.paymentStatus!,
                            style: GoogleFonts.poppins(
                              color: _paymentColor,
                              fontSize: 9.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
              if (booking.isUpcoming && !_isCancelled)
                GestureDetector(
                  onTap: () => _confirmCancel(context),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 7),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFF6B6B).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: const Color(0xFFFF6B6B).withOpacity(0.3),
                      ),
                    ),
                    child: Text(
                      'Cancel',
                      style: GoogleFonts.poppins(
                        color: const Color(0xFFFF6B6B),
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _badge(
      {required IconData icon,
        required String label,
        required Color bg}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
          color: bg, borderRadius: BorderRadius.circular(20)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: Colors.white54),
          const SizedBox(width: 5),
          Text(label,
              style: GoogleFonts.poppins(
                  color: Colors.white, fontSize: 10.sp)),
        ],
      ),
    );
  }

  Widget _infoChip({required IconData icon, required String label}) {
    return Container(
      padding:
      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: Colors.white38),
          const SizedBox(width: 5),
          Text(label,
              style: GoogleFonts.poppins(
                  color: Colors.white54, fontSize: 10.sp)),
        ],
      ),
    );
  }

  void _confirmCancel(BuildContext context) {
    Get.dialog(AlertDialog(
      backgroundColor: const Color(0xFF0A2A3C),
      shape:
      RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Text('Cancel Booking?',
          style: GoogleFonts.poppins(
              color: Colors.white, fontWeight: FontWeight.w600)),
      content: Text(
        'Are you sure you want to cancel this session at '
            '${booking.spot?.name ?? 'this spot'}? This may not be reversible.',
        style:
        GoogleFonts.poppins(color: Colors.white54, fontSize: 13),
      ),
      actions: [
        TextButton(
          onPressed: () => Get.back(),
          child: Text('Keep it',
              style: GoogleFonts.poppins(color: Colors.white54)),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor:
            const Color(0xFFFF6B6B).withOpacity(0.2),
            foregroundColor: const Color(0xFFFF6B6B),
            elevation: 0,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10)),
          ),
          onPressed: () {
            Get.back();
            controller.cancelBooking(booking.id);
          },
          child: Text('Cancel Booking',
              style:
              GoogleFonts.poppins(fontWeight: FontWeight.w600)),
        ),
      ],
    ));
  }
}


