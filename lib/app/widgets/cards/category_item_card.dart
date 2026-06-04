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
        ? (data['name'] ?? 'Surf Course')
        : (data['name'] ?? 'Surf Session');

    final Map<String, dynamic> org = data['organization'] ?? {};
    final String city = (org['city'] ?? '').toString();
    final String country = (org['country'] ?? '').toString();
    final String location = city.isNotEmpty && country.isNotEmpty
        ? '$city, $country'
        : city.isNotEmpty
        ? city
        : country;
    final String orgName = org['name'] ?? 'WaveClub';

    List<dynamic> images = data['images'] ?? org['images'] ?? [];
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
              'id': item.data["id"],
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
