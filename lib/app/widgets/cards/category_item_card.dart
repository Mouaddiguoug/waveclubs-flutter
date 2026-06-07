/*
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:logger/logger.dart';
import 'package:sizer/sizer.dart';
import 'package:waveclubs_flutter/app/constants/constant_colors.dart';
import 'package:waveclubs_flutter/app/data/models/recommendation_item.dart';
import '../../data/providers/recommendations_provider.dart';
import 'package:intl/intl.dart';

import '../../modules/details/controllers/details_controller.dart';
import '../../routes/app_pages.dart';

class CategoryItemCard extends StatelessWidget {
  final RecommendationItem item;

  const CategoryItemCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final data = item.data;
    final isCourse = item.type == 'course' || item.type == 'course_template';

    final String title = isCourse
        ? (data.name ?? 'Surf Course')
        : (data.name ?? 'Surf Session');

    final Map<String, dynamic> org = data.organization?.toJson() ?? {};
    final String city = (org['city'] ?? '').toString();
    final String country = (org['country'] ?? '').toString();
    final String location = city.isNotEmpty && country.isNotEmpty
        ? '$city, $country'
        : city.isNotEmpty
        ? city
        : country;
    final String orgName = org['name'] ?? 'WaveClub';

    List<dynamic> images = data.images ?? org['images'] ?? [];
    String imageUrl = images.isNotEmpty
        ? images.first
        : 'https://images.unsplash.com/photo-1502680390469-be75c86b636f?q=80&w=2940&auto=format&fit=crop';

    return Material(
      child: InkWell(
        onTap: () {
          var type = DetailType.course;

          switch (item.type) {
            case "session":
              type = DetailType.session;
              break;
            case "course_template":
              type = DetailType.courseTemplate;
              break;
            case "rental":
              type = DetailType.rental;
              break;
            case "camp":
              type = DetailType.camp;
              break;
            default:
              type = DetailType.course;
          }

          Get.toNamed(
            Routes.DETAILS,
            arguments: {
              'type': type, // .session | .course | .rental | .camp
              'id': item.data.id,
              'orgId': item.data.organization?.id,
            },
          );
        },
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: AppColors.bgCard,
            border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.15),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Image part
              Expanded(
                flex: 4,
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                  child: CachedNetworkImage(
                    imageUrl: imageUrl,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorWidget: (context, url, error) => Container(
                      color: AppColors.bgSecondary,
                      child: const Icon(
                        Icons.waves,
                        color: Colors.white54,
                        size: 30,
                      ),
                    ),
                  ),
                ),
              ),
              // Bottom Info part
              Expanded(
                flex: 1,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10.0,
                    vertical: 8.0,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        title,
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(
                                Icons.location_on,
                                color: Colors.white70,
                                size: 12,
                              ),
                              const SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  location,
                                  style: GoogleFonts.poppins(
                                    color: Colors.white70,
                                    fontSize: 13.sp,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            orgName,
                            style: GoogleFonts.poppins(
                              color: AppColors.accentGreen,
                              fontSize: 10,
                              fontWeight: FontWeight.w500,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
*/


import 'dart:math';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:logger/logger.dart';
import 'package:sizer/sizer.dart';
import 'package:waveclubs_flutter/app/constants/constant_colors.dart';
import 'package:waveclubs_flutter/app/data/models/recommendation_item.dart';
import 'package:waveclubs_flutter/app/modules/details/controllers/details_controller.dart';
import 'package:waveclubs_flutter/app/routes/app_pages.dart';

class CategoryItemCard extends StatelessWidget {
  final RecommendationItem item;

  const CategoryItemCard({super.key, required this.item});

  // ── Derived data ────────────────────────────────────────────────────────────

  static const _fallbackImage =
      'https://images.unsplash.com/photo-1502680390469-be75c86b636f'
      '?q=80&w=2940&auto=format&fit=crop';

  RecommendationItemData get _data => item.data;

  bool get _isCourse =>
      item.type == 'course' || item.type == 'course_template';

  String get _title =>
      (_data.name)
          ?.trim()
          .isNotEmpty == true
          ? _data.name as String
          : _isCourse ? 'Surf Course' : 'Surf Session';

  Organization? get _org {
    return _data.organization;
  }

  String get _location {
    final city = (_org?.city ?? '').toString().trim();
    final country = (_org?.country ?? '').toString().trim();
    if (city.isNotEmpty && country.isNotEmpty) return '$city, $country';
    return city.isNotEmpty ? city : country;
  }

  String get _orgName =>
      (_org?.name)?.trim() ?? 'WaveClubs';

  String get _imageUrl {
    final images = _data.images;
    if (images is List && images!.isNotEmpty) {
      return images.first;
    }
/*    final orgImages = _org?.images;
    if (orgImages is List && orgImages!.isNotEmpty) {
      return orgImages.first;
    }*/
    return _fallbackImage;
  }

  double? get _price {
    // For courses/templates: lowest variant price
    final variants = _data.variants;
    if (variants is List && variants!.isNotEmpty) {
      final prices = variants
          .map((v) {
        final p = v.price;
        return (p is num) ? p?.toDouble() : null;
      })
          .whereType<double>()
          .where((p) => p > 0)
          .toList();
      if (prices.isNotEmpty) {
        prices.sort();
        return prices.first;
      }
    }
    final p = _data.price!;
    if (p > 0) return p.toDouble();
    return null;
  }

  bool get _hasMultipleVariants {
    final variants = _data.variants;
    return variants is List && variants!.length > 1;
  }

  // Duration label e.g. "5 days · 2h/day"
  String? get _durationLabel {
    final days = _data.durationDays;
    final hours = _data.durationHours;
    if (days == null && hours == null) return null;
    final parts = <String>[];
    if (days != null) parts.add('${days}d');
    if (hours != null) parts.add('${hours}h/day');
    return parts.join(' · ');
  }

  // Session-specific: date + time
  String? get _sessionDateTime {
    final date = _data.date;
    final start = _data.startTime;
    final end = _data.endTime;
    if (date == null) return null;
    try {
      final d = DateTime.parse(date);
      const months = [
        '', 'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
        'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
      ];
      final formatted = '${months[d.month]} ${d.day}';
      if (start != null && end != null) return '$formatted · $start–$end';
      return formatted;
    } catch (_) {
      return date;
    }
  }

  int get _matchScore => item.matchScore.clamp(0, 100);

  // ── Type config ─────────────────────────────────────────────────────────────

  ({Color color, String label, IconData icon}) get _typeConfig {
    switch (item.type) {
      case 'session':
        return (
        color: const Color(0xFF0096FF),
        label: 'Session',
        icon: Icons.waves_rounded,
        );
      case 'course':
      case 'course_template':
        return (
        color: const Color(0xFF00D4AA),
        label: 'Course',
        icon: Icons.school_rounded,
        );
      case 'rental':
        return (
        color: const Color(0xFFFFB347),
        label: 'Rental',
        icon: Icons.surfing_rounded,
        );
      case 'camp':
        return (
        color: const Color(0xFFFF6B6B),
        label: 'Camp',
        icon: Icons.cabin_rounded,
        );
      default:
        return (
        color: const Color(0xFF00D4AA),
        label: 'Course',
        icon: Icons.school_rounded,
        );
    }
  }

  DetailType get _detailType {
    switch (item.type) {
      case 'session':
        return DetailType.session;
      case 'course_template':
        return DetailType.courseTemplate;
      case 'rental':
        return DetailType.rental;
      case 'camp':
        return DetailType.camp;
      default:
        return DetailType.course;
    }
  }

  // ── Build ────────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final cfg = _typeConfig;

    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () =>
            Get.toNamed(
              Routes.DETAILS,
              arguments: {
                'type': _detailType,
                'id': _data.id,
              },
            ),
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: AppColors.bgCard,
            border: Border.all(
              color: cfg.color.withValues(alpha: 0.12),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.18),
                blurRadius: 14,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Image ──────────────────────────────────────────────────
              Expanded(
                flex: 5,
                child: _ImageSection(
                  imageUrl: _imageUrl,
                  typeColor: cfg.color,
                  typeLabel: cfg.label,
                  typeIcon: cfg.icon,
                  matchScore: _matchScore,
                  price: _price,
                  hasMultipleVariants: _hasMultipleVariants,
                ),
              ),
              // ── Info ───────────────────────────────────────────────────
              Expanded(
                child: _InfoSection(
                  title: _title,
                  orgName: _orgName,
                  location: _location,
                  typeColor: cfg.color,
                  durationLabel: _durationLabel,
                  sessionDateTime: _sessionDateTime,
                  isCourse: _isCourse,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Image Section ────────────────────────────────────────────────────────────

class _ImageSection extends StatelessWidget {
  final String imageUrl;
  final Color typeColor;
  final String typeLabel;
  final IconData typeIcon;
  final int matchScore;
  final double? price;
  final bool hasMultipleVariants;

  const _ImageSection({
    required this.imageUrl,
    required this.typeColor,
    required this.typeLabel,
    required this.typeIcon,
    required this.matchScore,
    required this.price,
    required this.hasMultipleVariants,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Image with shimmer placeholder
          CachedNetworkImage(
            imageUrl: imageUrl,
            fit: BoxFit.cover,
            placeholder: (_, test) {
              return _Shimmer();
            },
            errorWidget: (_, _, _) =>
                Container(
                  color: const Color(0xFF0A2A3C),
                  child: const Icon(Icons.waves_rounded,
                      color: Colors.white24, size: 36),
                ),
          ),

          // Bottom gradient for readability
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, Color(0xCC051923)],
                stops: [0.45, 1.0],
              ),
            ),
          ),

          // Top-left: type badge
          Positioned(
            top: 10,
            left: 10,
            child: _TypeBadge(
                color: typeColor, label: typeLabel, icon: typeIcon),
          ),

          // Top-right: match score (if meaningful)
          if (matchScore >= 60)
            Positioned(
              top: 10,
              right: 10,
              child: _MatchBadge(score: matchScore),
            ),

          // Bottom-right: price
          if (price != null)
            Positioned(
              bottom: 8,
              right: 10,
              child: _PriceBadge(
                price: price!,
                color: typeColor,
                hasMultiple: hasMultipleVariants,
              ),
            ),
        ],
      ),
    );
  }
}

// ─── Info Section ─────────────────────────────────────────────────────────────

class _InfoSection extends StatelessWidget {
  final String title;
  final String orgName;
  final String location;
  final Color typeColor;
  final String? durationLabel;
  final String? sessionDateTime;
  final bool isCourse;

  const _InfoSection({
    required this.title,
    required this.orgName,
    required this.location,
    required this.typeColor,
    required this.durationLabel,
    required this.sessionDateTime,
    required this.isCourse,
  });

  @override
  Widget build(BuildContext context) {
    final meta = sessionDateTime ?? durationLabel;

    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Title
          Text(
            title,
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 15.sp,
              fontWeight: FontWeight.w600,
              height: 1.25,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),

          // Meta + location row
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Duration / date-time
              if (meta != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Row(
                    children: [
                      Icon(
                        isCourse
                            ? Icons.calendar_today_rounded
                            : Icons.access_time_rounded,
                        color: typeColor.withValues(alpha: 0.7),
                        size: 11,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          meta,
                          style: GoogleFonts.poppins(
                            color: typeColor.withValues(alpha: 0.85),
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),

              // Location + org
              Row(
                children: [
                  const Icon(Icons.location_on_rounded,
                      color: Colors.white38, size: 11),
                  const SizedBox(width: 3),
                  Expanded(
                    child: Text(
                      location.isNotEmpty ? location : orgName,
                      style: GoogleFonts.poppins(
                        color: Colors.white54,
                        fontSize: 10.sp,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (location.isNotEmpty) ...[
                    Flexible(
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          orgName,
                          style: GoogleFonts.poppins(
                            color: AppColors.accentGreen,
                            fontSize: 10.sp,
                            fontWeight: FontWeight.w500,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─── Micro widgets ────────────────────────────────────────────────────────────

class _TypeBadge extends StatelessWidget {
  final Color color;
  final String label;
  final IconData icon;

  const _TypeBadge(
      {required this.color, required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.45)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 11),
          const SizedBox(width: 4),
          Text(
            label,
            style: GoogleFonts.poppins(
              color: color,
              fontSize: 9.sp,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }
}

class _MatchBadge extends StatelessWidget {
  final int score;

  const _MatchBadge({required this.score});

  Color get _color {
    if (score >= 90) return const Color(0xFF00D4AA);
    if (score >= 75) return const Color(0xFFFFB347);
    return Colors.white54;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _color.withValues(alpha: 0.5)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.bolt_rounded, color: _color, size: 11),
          const SizedBox(width: 2),
          Text(
            '$score%',
            style: GoogleFonts.poppins(
              color: _color,
              fontSize: 9.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _PriceBadge extends StatelessWidget {
  final double price;
  final Color color;
  final bool hasMultiple;

  const _PriceBadge(
      {required this.price, required this.color, required this.hasMultiple});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Text(
        '${hasMultiple ? 'from ' : ''}\$${price.toStringAsFixed(0)}',
        style: GoogleFonts.poppins(
          color: color,
          fontSize: 10.sp,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

/// Simple animated shimmer placeholder while image loads.
class _Shimmer extends StatefulWidget {
  @override
  State<_Shimmer> createState() => _ShimmerState();
}

class _ShimmerState extends State<_Shimmer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )
      ..repeat(reverse: true);
    _anim = CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _anim,
      builder: (_, __) =>
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  const Color(0xFF0A2A3C),
                  Color.lerp(
                    const Color(0xFF0A2A3C),
                    const Color(0xFF0D3A50),
                    _anim.value,
                  )!,
                  const Color(0xFF0A2A3C),
                ],
                stops: const [0.0, 0.5, 1.0],
              ),
            ),
          ),
    );
  }
}