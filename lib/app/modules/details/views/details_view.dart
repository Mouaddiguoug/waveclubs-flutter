import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ionicons/ionicons.dart';
import 'package:sizer/sizer.dart';

import '../controllers/details_controller.dart';

class DetailsView extends GetView<DetailsController> {
  const DetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF051923),
      body: Obx(() {
        if (controller.isLoading.value) return const _LoadingState();
        return Stack(
          children: [
            CustomScrollView(
              slivers: [
                _ImageHeader(ctrl: controller),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(5.w, 2.h, 5.w, 18.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _TitleRow(ctrl: controller),
                        SizedBox(height: 2.h),
                        _OrgRow(ctrl: controller),
                        SizedBox(height: 2.5.h),
                        _QuickStats(ctrl: controller),
                        SizedBox(height: 2.5.h),
                        ..._buildTypeSection(controller),
                        if (controller.bookingError.value.isNotEmpty) ...[
                          SizedBox(height: 2.h),
                          _ErrorBanner(message: controller.bookingError.value),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: _BottomCTA(ctrl: controller),
            ),
          ],
        );
      }),
    );
  }

  List<Widget> _buildTypeSection(DetailsController ctrl) {
    switch (ctrl.itemType) {
      case DetailType.session:
        return [_SessionSection(ctrl: ctrl)];
      case DetailType.course:
      case DetailType.courseTemplate:
        return [_CourseSection(ctrl: ctrl)];
      case DetailType.rental:
        return [_RentalSection(ctrl: ctrl)];
      case DetailType.camp:
        return [_CampSection(ctrl: ctrl)];
    }
  }
}


class _LoadingState extends StatelessWidget {
  const _LoadingState();

  @override
  Widget build(BuildContext context) =>
      const Scaffold(
        backgroundColor: Color(0xFF051923),
        body: Center(
          child: CircularProgressIndicator(
            color: Color(0xFF00D4AA),
            strokeWidth: 2,
          ),
        ),
      );
}


class _ImageHeader extends StatelessWidget {
  final DetailsController ctrl;

  const _ImageHeader({required this.ctrl});

  @override
  Widget build(BuildContext context) {
    final images = ctrl.images;

    return SliverAppBar(
      expandedHeight: 36.h,
      pinned: true,
      backgroundColor: const Color(0xFF051923),
      leading: GestureDetector(
        onTap: () => Get.back(),
        child: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.black45,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(Ionicons.arrow_back, color: Colors.white),
        ),
      ),
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            Obx(() {
              final idx = ctrl.currentImageIndex.value;
              final url = images.isNotEmpty ? images[idx] : ctrl.heroImage;
              return CachedNetworkImage(
                imageUrl: url,
                fit: BoxFit.cover,
                placeholder: (_, __) =>
                    Container(
                      color: const Color(0xFF0A2A3C),
                      child: const Center(
                        child: CircularProgressIndicator(
                            color: Color(0xFF00D4AA), strokeWidth: 1.5),
                      ),
                    ),
                errorWidget: (_, __, ___) =>
                    Container(
                      color: const Color(0xFF0A2A3C),
                      child: const Icon(Ionicons.image_outline,
                          color: Colors.white12, size: 48),
                    ),
              );
            }),
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Color(0xFF051923)],
                  stops: [0.5, 1.0],
                ),
              ),
            ),
            if (images.length > 1)
              Positioned(
                bottom: 14,
                left: 0,
                right: 0,
                child: Obx(() =>
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(images.length, (i) {
                        final active = ctrl.currentImageIndex.value == i;
                        return GestureDetector(
                          onTap: () => ctrl.currentImageIndex.value = i,
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            margin: const EdgeInsets.symmetric(horizontal: 3),
                            width: active ? 20 : 6,
                            height: 6,
                            decoration: BoxDecoration(
                              color: active
                                  ? const Color(0xFF00D4AA)
                                  : Colors.white30,
                              borderRadius: BorderRadius.circular(3),
                            ),
                          ),
                        );
                      }),
                    )),
              ),
            if (images.length > 1)
              GestureDetector(
                onHorizontalDragEnd: (d) {
                  if (d.primaryVelocity == null) return;
                  if (d.primaryVelocity! < -200) {
                    ctrl.currentImageIndex.value =
                        (ctrl.currentImageIndex.value + 1) % images.length;
                  } else if (d.primaryVelocity! > 200) {
                    ctrl.currentImageIndex.value =
                        (ctrl.currentImageIndex.value - 1 + images.length) %
                            images.length;
                  }
                },
              ),
          ],
        ),
      ),
    );
  }
}


class _TitleRow extends StatelessWidget {
  final DetailsController ctrl;

  const _TitleRow({required this.ctrl});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                decoration: BoxDecoration(
                  color: ctrl.typeColor.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                      color: ctrl.typeColor.withValues(alpha: .4)),
                ),
                child: Text(
                  ctrl.typeLabel.toUpperCase(),
                  style: GoogleFonts.poppins(
                    color: ctrl.typeColor,
                    fontSize: 9.sp,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.8,
                  ),
                ),
              ),
              SizedBox(height: 0.8.h),
              Text(
                ctrl.title,
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w700,
                  height: 1.2,
                ),
              ),
            ],
          ),
        ),

        Obx(() =>
            _PriceBadge(
              price: ctrl.displayPrice,
              color: ctrl.typeColor,
            )),
      ],
    );
  }
}

class _PriceBadge extends StatelessWidget {
  final double price;
  final Color color;

  const _PriceBadge({required this.price, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            '\$${price.toStringAsFixed(2)}',
            style: GoogleFonts.poppins(
              color: color,
              fontSize: 16.sp,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}


class _OrgRow extends StatelessWidget {
  final DetailsController ctrl;

  const _OrgRow({required this.ctrl});

  @override
  Widget build(BuildContext context) {
    final org = ctrl.orgData;
    final name = org['name'] ?? '';
    final city = org['city'] ?? '';
    final country = org['country'] ?? '';
    final logo = org['logo']?.toString();
    final location = [city, country].where((s) => s.isNotEmpty).join(', ');

    if (name.isEmpty) return const SizedBox.shrink();

    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white12),
            color: const Color(0xFF0A2A3C),
          ),
          child: ClipOval(
            child: logo != null && logo.isNotEmpty
                ? CachedNetworkImage(
              imageUrl: logo,
              fit: BoxFit.cover,
              errorWidget: (_, __, ___) =>
              const Icon(Ionicons.business_outline,
                  color: Colors.white38, size: 18),
            )
                : const Icon(Ionicons.business_outline,
                color: Colors.white38, size: 18),
          ),
        ),
        SizedBox(width: 3.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (location.isNotEmpty)
                Row(
                  children: [
                    const Icon(Ionicons.location_outline,
                        size: 12, color: Colors.white38),
                    const SizedBox(width: 3),
                    Text(
                      location,
                      style: GoogleFonts.poppins(
                          color: Colors.white38, fontSize: 10.sp),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _QuickStats extends StatelessWidget {
  final DetailsController ctrl;

  const _QuickStats({required this.ctrl});

  @override
  Widget build(BuildContext context) {
    final stats = _buildStats(ctrl);
    if (stats.isEmpty) return const SizedBox.shrink();

    return Container(
      padding: EdgeInsets.symmetric(vertical: 1.8.h),
      decoration: BoxDecoration(
        color: const Color(0xFF0A2A3C),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: stats
            .expand((s) =>
        [
          s,
          if (s != stats.last)
            Container(width: 1, height: 36, color: Colors.white10),
        ])
            .toList(),
      ),
    );
  }

  List<Widget> _buildStats(DetailsController ctrl) {
    Widget stat(IconData icon, String value, String label) =>
        Column(
          children: [
            Icon(icon, color: const Color(0xFF00D4AA), size: 18),
            SizedBox(height: 0.4.h),
            Text(value,
                style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w700)),
            Text(label,
                style: GoogleFonts.poppins(
                    color: Colors.white38, fontSize: 9.sp)),
          ],
        );

    switch (ctrl.itemType) {
      case DetailType.session:
        final d = ctrl.rawData.value ?? {};
        final date = d['date'] ?? '';
        final start = d['startTime'] ?? '';
        final end = d['endTime'] ?? '';
        final spots = ctrl.spotsAvailable;
        return [
          if (date.isNotEmpty) stat(
              Ionicons.calendar_outline, _fmtDate(date), 'Date'),
          if (start.isNotEmpty) stat(
              Ionicons.time_outline, '$start - $end', 'Time'),
          stat(Ionicons.people_outline, '$spots', 'Spots left'),
        ];

      case DetailType.course:
      case DetailType.courseTemplate:
        final d = ctrl.rawData.value ?? {};
        final days = d['durationDays'];
        final hours = d['durationHours'];
        final start = d['startDate'] ?? '';
        final level = d['level'] ?? '';
        return [
          if (start.isNotEmpty) stat(
              Ionicons.calendar_outline, _fmtDate(start), 'Starts'),
          if (days != null) stat(
              Ionicons.sunny_outline, '${days}d', 'Duration'),
          if (hours != null) stat(
              Ionicons.time_outline, '${hours}h', 'Per day'),
          if (level.isNotEmpty) stat(
              Ionicons.trophy_outline, _cap(level), 'Level'),
        ];

      case DetailType.rental:
        final eq = ctrl.equipment.value;
        return [
          if (eq?.type != null)
            stat(Ionicons.cube_outline, _cap(eq!.type!), 'Type'),
          if (eq?.size != null)
            stat(Ionicons.resize_outline, eq!.size!, 'Size'),
          stat(Ionicons.checkmark_circle_outline,
              '${eq?.availableQuantity ?? 0}', 'Available'),
        ];

      case DetailType.camp:
        final p = ctrl.surfPackage.value;
        return [
          if (p?.durationDays != null)
            stat(Ionicons.sunny_outline, '${p!.durationDays}d', 'Duration'),
          stat(Ionicons.people_outline, '${p?.spotsAvailable ?? 0}',
              'Spots left'),
          stat(Ionicons.person_outline, '${p?.capacity ?? 0}', 'Max size'),
        ];
    }
  }

  String _fmtDate(String s) {
    try {
      final d = DateTime.parse(s);
      const m = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
        'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
      return '${m[d.month - 1]} ${d.day}';
    } catch (_) {
      return s;
    }
  }

  String _cap(String s) =>
      s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);
}


class _SessionSection extends StatelessWidget {
  final DetailsController ctrl;

  const _SessionSection({required this.ctrl});

  @override
  Widget build(BuildContext context) {
    final d = ctrl.rawData.value ?? {};
    final spot = d['spot'] as Map? ?? {};
    final spotName = spot['name'] ?? '';
    final spotType = spot['type'] ?? '';
    final status = d['status'] ?? '';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (spotName.isNotEmpty) ...[
          _SectionHeader(icon: Ionicons.location_outline, title: 'Surf Spot'),
          SizedBox(height: 1.h),
          _InfoCard(children: [
            _InfoRow(
              icon: Ionicons.location_outline,
              label: 'Location',
              value: spotName,
            ),
            if (spotType.isNotEmpty)
              _InfoRow(
                icon: Ionicons.water_outline,
                label: 'Type',
                value: _cap(spotType),
              ),
          ]),
          SizedBox(height: 2.5.h),
        ],
        _SectionHeader(icon: Ionicons.information_circle_outline,
            title: 'Session Details'),
        SizedBox(height: 1.h),
        _InfoCard(children: [
          _InfoRow(
            icon: Ionicons.pulse_outline,
            label: 'Status',
            value: _cap(status),
            valueColor: status == 'open'
                ? const Color(0xFF00D4AA)
                : Colors.white54,
          ),
          _InfoRow(
            icon: Ionicons.people_outline,
            label: 'Spots Remaining',
            value: '${ctrl.spotsAvailable}',
          ),
        ]),
      ],
    );
  }

  String _cap(String s) =>
      s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);
}


class _CourseSection extends StatelessWidget {
  final DetailsController ctrl;

  const _CourseSection({required this.ctrl});

  @override
  Widget build(BuildContext context) {
    final d = ctrl.rawData.value ?? {};
    final description = d['description'] as String? ?? '';
    final groupings = (d['groupingOptions'] as List?)
        ?.map((e) => e.toString())
        .toList() ?? [];
    final levels = (d['levelOptions'] as List?)
        ?.map((e) => e.toString())
        .toList() ?? [];
    final variants = (d['variants'] as List?)
        ?.map((v) => Map<String, dynamic>.from(v as Map))
        .toList() ?? [];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (description.isNotEmpty) ...[
          _SectionHeader(icon: Ionicons.book_outline, title: 'About'),
          SizedBox(height: 1.h),
          Text(
            description,
            style: GoogleFonts.poppins(
              color: Colors.white60,
              fontSize: 12.sp,
              height: 1.6,
            ),
          ),
          SizedBox(height: 2.5.h),
        ],
        if (groupings.isNotEmpty) ...[
          _SectionHeader(icon: Ionicons.people_outline, title: 'Group Type'),
          SizedBox(height: 1.h),
          Obx(() =>
              _OptionChips(
                options: groupings,
                selected: ctrl.selectedGrouping.value,
                color: ctrl.typeColor,
                onSelect: ctrl.selectGrouping,
              )),
          SizedBox(height: 2.5.h),
        ],
        if (levels.isNotEmpty) ...[
          _SectionHeader(icon: Ionicons.trophy_outline, title: 'Skill Level'),
          SizedBox(height: 1.h),
          Obx(() =>
              _OptionChips(
                options: levels,
                selected: ctrl.selectedLevel.value,
                color: ctrl.typeColor,
                onSelect: ctrl.selectLevel,
              )),
          SizedBox(height: 2.5.h),
        ],
        if (variants.isNotEmpty) ...[
          _SectionHeader(
              icon: Ionicons.list_outline, title: 'Available Options'),
          SizedBox(height: 1.h),
          ...variants.map((v) =>
              Obx(() =>
                  _VariantTile(
                    variant: v,
                    isSelected:
                    ctrl.selectedVariantId.value == v['id']?.toString(),
                    color: ctrl.typeColor,
                    onTap: () {
                      ctrl.selectedVariantId.value = v['id']?.toString() ?? '';
                      if (v['grouping'] != null) {
                        ctrl.selectedGrouping.value = v['grouping'];
                      }
                      if (v['level'] != null) {
                        ctrl.selectedLevel.value = v['level'];
                      }
                    },
                  ))),
        ],
      ],
    );
  }
}

class _VariantTile extends StatelessWidget {
  final Map<String, dynamic> variant;
  final bool isSelected;
  final Color color;
  final VoidCallback onTap;

  const _VariantTile({
    required this.variant,
    required this.isSelected,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cap = variant['capacity'] as int? ?? 0;
    final booked = variant['bookedCount']["low"] as int? ?? 0;
    final spots = cap - booked;
    final price = (variant['price'] as num?)?.toDouble() ?? 0;
    final grouping = variant['grouping'] ?? '';
    final level = variant['level'] ?? '';

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: EdgeInsets.only(bottom: 1.h),
        padding: EdgeInsets.all(4.w),
        decoration: BoxDecoration(
          color: isSelected
              ? color.withOpacity(0.1)
              : const Color(0xFF0A2A3C),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? color.withOpacity(0.6) : Colors.white10,
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      if (grouping.isNotEmpty) ...[
                        _chip(grouping, color),
                        SizedBox(width: 1.5.w),
                      ],
                      if (level.isNotEmpty) _chip(level, Colors.white54),
                    ],
                  ),
                  SizedBox(height: 0.5.h),
                  Text(
                    '$spots spots left',
                    style: GoogleFonts.poppins(
                        color: spots > 0
                            ? Colors.white54
                            : const Color(0xFFFF6B6B),
                        fontSize: 10.sp),
                  ),
                ],
              ),
            ),
            Text(
              '\$${price.toStringAsFixed(2)}',
              style: GoogleFonts.poppins(
                color: isSelected ? color : Colors.white,
                fontSize: 14.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
            if (isSelected)
              Padding(
                padding: EdgeInsets.only(left: 2.w),
                child: Icon(Ionicons.checkmark_circle,
                    color: color, size: 18),
              ),
          ],
        ),
      ),
    );
  }

  Widget _chip(String label, Color c) =>
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(
          color: c.withOpacity(0.12),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label[0].toUpperCase() + label.substring(1),
          style: GoogleFonts.poppins(color: c, fontSize: 9.sp),
        ),
      );
}


class _RentalSection extends StatelessWidget {
  final DetailsController ctrl;

  const _RentalSection({required this.ctrl});

  @override
  Widget build(BuildContext context) {
    final eq = ctrl.equipment.value;
    if (eq == null) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionHeader(icon: Ionicons.cube_outline, title: 'Equipment Info'),
        SizedBox(height: 1.h),
        _InfoCard(children: [
          if (eq.type != null)
            _InfoRow(
                icon: Ionicons.cube_outline,
                label: 'Type',
                value: _cap(eq.type!)),
          if (eq.size != null)
            _InfoRow(
                icon: Ionicons.resize_outline,
                label: 'Size',
                value: eq.size!),
          _InfoRow(
            icon: Ionicons.checkmark_circle_outline,
            label: 'Availability',
            value: eq.availabilityLabel,
            valueColor: eq.isAvailable
                ? const Color(0xFF00D4AA)
                : const Color(0xFFFF6B6B),
          ),
        ]),
        SizedBox(height: 2.5.h),
        _SectionHeader(icon: Ionicons.time_outline, title: 'Rental Duration'),
        SizedBox(height: 1.h),
        Obx(() =>
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFF0A2A3C),
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.all(4),
              child: Row(
                children: [
                  _durationTab('By Hour', !ctrl.rentByDay.value,
                          () => ctrl.rentByDay.value = false),
                  _durationTab('By Day', ctrl.rentByDay.value,
                          () => ctrl.rentByDay.value = true),
                ],
              ),
            )),
        SizedBox(height: 1.5.h),
        Obx(() =>
        ctrl.rentByDay.value
            ? _Stepper(
          label: 'Days',
          value: ctrl.rentalDays.value,
          min: 1,
          max: 30,
          onDecrement: () =>
          ctrl.rentalDays.value =
              (ctrl.rentalDays.value - 1).clamp(1, 30),
          onIncrement: () =>
          ctrl.rentalDays.value =
              (ctrl.rentalDays.value + 1).clamp(1, 30),
          unitPrice: eq.pricePerDay ?? 0,
          unit: '/day',
        )
            : _Stepper(
          label: 'Hours',
          value: ctrl.rentalHours.value,
          min: 1,
          max: 24,
          onDecrement: () =>
          ctrl.rentalHours.value =
              (ctrl.rentalHours.value - 1).clamp(1, 24),
          onIncrement: () =>
          ctrl.rentalHours.value =
              (ctrl.rentalHours.value + 1).clamp(1, 24),
          unitPrice: eq.pricePerHour ?? 0,
          unit: '/hr',
        )),
      ],
    );
  }

  Widget _durationTab(String label, bool active, VoidCallback onTap) =>
      Expanded(
        child: GestureDetector(
          onTap: onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              color: active
                  ? const Color(0xFFFFB347)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: Text(
                label,
                style: GoogleFonts.poppins(
                  color: active ? const Color(0xFF051923) : Colors.white38,
                  fontSize: 11.sp,
                  fontWeight:
                  active ? FontWeight.w700 : FontWeight.w400,
                ),
              ),
            ),
          ),
        ),
      );

  String _cap(String s) =>
      s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);
}

class _Stepper extends StatelessWidget {
  final String label;
  final int value;
  final int min;
  final int max;
  final VoidCallback onDecrement;
  final VoidCallback onIncrement;
  final double unitPrice;
  final String unit;

  const _Stepper({
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.onDecrement,
    required this.onIncrement,
    required this.unitPrice,
    required this.unit,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.8.h),
      decoration: BoxDecoration(
        color: const Color(0xFF0A2A3C),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: GoogleFonts.poppins(
                    color: Colors.white, fontSize: 13.sp,
                    fontWeight: FontWeight.w600),
              ),
              Text(
                '\$${unitPrice.toStringAsFixed(2)}$unit',
                style: GoogleFonts.poppins(
                    color: const Color(0xFFFFB347), fontSize: 10.sp),
              ),
            ],
          ),
          const Spacer(),
          _stepBtn(Ionicons.remove_outline, onDecrement, value <= min),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w),
            child: Text(
              '$value',
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 18.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          _stepBtn(Ionicons.add_outline, onIncrement, value >= max),
        ],
      ),
    );
  }

  Widget _stepBtn(IconData icon, VoidCallback onTap, bool disabled) =>
      GestureDetector(
        onTap: disabled ? null : onTap,
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: disabled
                ? Colors.white.withOpacity(0.04)
                : const Color(0xFFFFB347).withOpacity(0.12),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: disabled
                  ? Colors.white12
                  : const Color(0xFFFFB347).withOpacity(0.3),
            ),
          ),
          child: Icon(
            icon,
            color: disabled ? Colors.white24 : const Color(0xFFFFB347),
            size: 18,
          ),
        ),
      );
}


class _CampSection extends StatelessWidget {
  final DetailsController ctrl;

  const _CampSection({required this.ctrl});

  @override
  Widget build(BuildContext context) {
    final p = ctrl.surfPackage.value;
    if (p == null) return const SizedBox.shrink();

    final fill = p.fillPercent;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (p.description?.isNotEmpty ?? false) ...[
          _SectionHeader(icon: Ionicons.book_outline, title: 'About'),
          SizedBox(height: 1.h),
          Text(
            p.description!,
            style: GoogleFonts.poppins(
              color: Colors.white60,
              fontSize: 12.sp,
              height: 1.6,
            ),
          ),
          SizedBox(height: 2.5.h),
        ],
        _SectionHeader(icon: Ionicons.people_outline, title: 'Availability'),
        SizedBox(height: 1.h),
        Container(
          padding: EdgeInsets.all(4.w),
          decoration: BoxDecoration(
            color: const Color(0xFF0A2A3C),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.white.withOpacity(0.05)),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${p.spotsAvailable} spots left',
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    '${p.bookedCount ?? 0} / ${p.capacity ?? 0} booked',
                    style: GoogleFonts.poppins(
                        color: Colors.white38, fontSize: 10.sp),
                  ),
                ],
              ),
              SizedBox(height: 1.h),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: fill.clamp(0.0, 1.0),
                  backgroundColor: Colors.white12,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    fill > 0.8
                        ? const Color(0xFFFF6B6B)
                        : const Color(0xFFFF6B6B).withOpacity(0.6),
                  ),
                  minHeight: 6,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 2.5.h),
        _SectionHeader(
            icon: Ionicons.information_circle_outline, title: 'Camp Details'),
        SizedBox(height: 1.h),
        _InfoCard(children: [
          if (p.durationDays != null)
            _InfoRow(
                icon: Ionicons.sunny_outline,
                label: 'Duration',
                value: '${p.durationDays} days'),
          _InfoRow(
              icon: Ionicons.people_outline,
              label: 'Max Capacity',
              value: '${p.capacity ?? '–'} people'),
        ]),
      ],
    );
  }
}


class _SectionHeader extends StatelessWidget {
  final IconData icon;
  final String title;

  const _SectionHeader({required this.icon, required this.title});

  @override
  Widget build(BuildContext context) =>
      Row(
        children: [
          Icon(icon, color: const Color(0xFF00D4AA), size: 16),
          SizedBox(width: 2.w),
          Text(
            title.toUpperCase(),
            style: GoogleFonts.poppins(
              color: Colors.white38,
              fontSize: 9.5.sp,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.1,
            ),
          ),
        ],
      );
}

class _InfoCard extends StatelessWidget {
  final List<Widget> children;

  const _InfoCard({required this.children});

  @override
  Widget build(BuildContext context) =>
      Container(
        decoration: BoxDecoration(
          color: const Color(0xFF0A2A3C),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.white.withOpacity(0.05)),
        ),
        child: Column(
          children: children
              .expand((w) =>
          [
            w,
            if (w != children.last)
              const Divider(height: 1, color: Colors.white10,
                  indent: 16, endIndent: 16),
          ])
              .toList(),
        ),
      );
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color? valueColor;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) =>
      Padding(
        padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.5.h),
        child: Row(
          children: [
            Icon(icon, color: Colors.white38, size: 16),
            SizedBox(width: 3.w),
            Expanded(
              child: Text(label,
                  style: GoogleFonts.poppins(
                      color: Colors.white54, fontSize: 12.sp)),
            ),
            Text(value,
                style: GoogleFonts.poppins(
                  color: valueColor ?? Colors.white,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                )),
          ],
        ),
      );
}

class _OptionChips extends StatelessWidget {
  final List<String> options;
  final String selected;
  final Color color;
  final ValueChanged<String> onSelect;

  const _OptionChips({
    required this.options,
    required this.selected,
    required this.color,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) =>
      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: options.map((o) {
          final active = selected == o;
          return GestureDetector(
            onTap: () => onSelect(o),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              padding:
              const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: active ? color.withOpacity(0.15) : const Color(
                    0xFF0A2A3C),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: active ? color.withOpacity(0.6) : Colors.white12,
                  width: active ? 1.5 : 1,
                ),
              ),
              child: Text(
                o[0].toUpperCase() + o.substring(1),
                style: GoogleFonts.poppins(
                  color: active ? color : Colors.white54,
                  fontSize: 11.sp,
                  fontWeight: active ? FontWeight.w700 : FontWeight.w400,
                ),
              ),
            ),
          );
        }).toList(),
      );
}

class _ErrorBanner extends StatelessWidget {
  final String message;

  const _ErrorBanner({required this.message});

  @override
  Widget build(BuildContext context) =>
      Container(
        padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.5.h),
        decoration: BoxDecoration(
          color: const Color(0xFFFF6B6B).withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFFF6B6B).withOpacity(0.3)),
        ),
        child: Row(
          children: [
            const Icon(Ionicons.warning_outline,
                color: Color(0xFFFF6B6B), size: 16),
            SizedBox(width: 2.w),
            Expanded(
              child: Text(message,
                  style: GoogleFonts.poppins(
                      color: const Color(0xFFFF6B6B), fontSize: 11.sp)),
            ),
          ],
        ),
      );
}


class _BottomCTA extends StatelessWidget {
  final DetailsController ctrl;

  const _BottomCTA({required this.ctrl});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(5.w, 1.5.h, 5.w, 3.h),
      decoration: BoxDecoration(
        color: const Color(0xFF051923),
        border: const Border(top: BorderSide(color: Colors.white10)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.4),
            blurRadius: 20,
            offset: const Offset(0, -6),
          ),
        ],
      ),
      child: Obx(() {
        final isSoldOut = ctrl.spotsAvailable <= 0 &&
            ctrl.itemType != DetailType.rental;
        final isBooked = ctrl.bookingSuccess.value;

        return Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Total',
                  style: GoogleFonts.poppins(
                      color: Colors.white38, fontSize: 10.sp),
                ),
                Text(
                  '\$${ctrl.displayPrice.toStringAsFixed(2)}',
                  style: GoogleFonts.poppins(
                    color: ctrl.typeColor,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
            SizedBox(width: 4.w),
            Expanded(
              child: ElevatedButton(
                onPressed: isSoldOut || isBooked || ctrl.isBooking.value
                    ? null
                    : ctrl.book,
                style: ElevatedButton.styleFrom(
                  backgroundColor: isBooked
                      ? Colors.white12
                      : isSoldOut
                      ? Colors.white12
                      : ctrl.typeColor,
                  foregroundColor: isBooked || isSoldOut
                      ? Colors.white38
                      : const Color(0xFF051923),
                  elevation: 0,
                  padding: EdgeInsets.symmetric(vertical: 1.8.h),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                ),
                child: ctrl.isBooking.value
                    ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    color: Color(0xFF051923),
                    strokeWidth: 2,
                  ),
                )
                    : Text(
                  isBooked
                      ? '✓ Booked!'
                      : isSoldOut
                      ? 'Sold Out'
                      : _ctaLabel(ctrl.itemType),
                  style: GoogleFonts.poppins(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ],
        );
      }),
    );
  }

  String _ctaLabel(DetailType t) {
    switch (t) {
      case DetailType.session:
        return 'Book Session';
      case DetailType.course:
        return 'Enroll Now';
      case DetailType.courseTemplate:
        return 'Enroll Now';
      case DetailType.rental:
        return 'Rent Now';
      case DetailType.camp:
        return 'Join Camp';
    }
  }
}
