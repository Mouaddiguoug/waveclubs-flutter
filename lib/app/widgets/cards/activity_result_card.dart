import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:waveclubs_flutter/app/constants/constant_colors.dart';

import '../../data/models/explore_chat_message.dart';

const _fallbackImage =
    'https://images.unsplash.com/photo-1502680390469-be75c86b636f?q=80&w=800&auto=format&fit=crop';

class ActivityResultCard extends StatelessWidget {
  final ActivityCard card;

  const ActivityResultCard({super.key, required this.card});

  @override
  Widget build(BuildContext context) {
    final imageUrl = (card.imageUrl?.isNotEmpty == true)
        ? card.imageUrl!
        : _fallbackImage;

    String formattedDate = '';
    if (card.date != null) {
      try {
        formattedDate = DateFormat('MMM d').format(DateTime.parse(card.date!));
      } catch (_) {
        formattedDate = card.date!;
      }
    }

    final spotsText = card.spotsAvailable != null
        ? '${card.spotsAvailable} spot${card.spotsAvailable == 1 ? '' : 's'} left'
        : null;

    final isLow = (card.spotsAvailable ?? 99) <= 3;

    return Container(
      width: 220,
      height: 170,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: AppColors.bgCard,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      clipBehavior: Clip.hardEdge,
      child: Stack(
        children: [
          // Background image
          Positioned.fill(
            child: CachedNetworkImage(
              imageUrl: imageUrl,
              fit: BoxFit.cover,
              errorWidget: (_, __, ___) => Container(
                color: AppColors.bgCard,
                child: const Icon(Icons.waves, color: Colors.white24, size: 40),
              ),
            ),
          ),

          // Gradient overlay
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withOpacity(0.75),
                  ],
                  stops: const [0.3, 1.0],
                ),
              ),
            ),
          ),

          // Type badge top-left
          Positioned(
            top: 10,
            left: 10,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: card.type == 'session'
                    ? AppColors.accentGreen
                    : AppColors.accentBlue,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                card.type == 'session' ? 'Session' : 'Course',
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),

          // Spots indicator top-right
          if (spotsText != null)
            Positioned(
              top: 10,
              right: 10,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                decoration: BoxDecoration(
                  color: isLow
                      ? AppColors.accentSoftRed.withOpacity(0.9)
                      : Colors.black45,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  spotsText,
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 9,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),

          // Bottom content
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(10, 0, 10, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    card.title,
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      if (formattedDate.isNotEmpty) ...[
                        const Icon(Icons.calendar_today,
                            color: Colors.white70, size: 11),
                        const SizedBox(width: 3),
                        Text(
                          formattedDate,
                          style: GoogleFonts.poppins(
                            color: Colors.white70,
                            fontSize: 10,
                          ),
                        ),
                        if (card.startTime != null) ...[
                          const SizedBox(width: 6),
                          const Icon(Icons.access_time,
                              color: Colors.white70, size: 11),
                          const SizedBox(width: 3),
                          Text(
                            card.startTime!,
                            style: GoogleFonts.poppins(
                              color: Colors.white70,
                              fontSize: 10,
                            ),
                          ),
                        ],
                      ],
                      const Spacer(),
                      if (card.price != null)
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: AppColors.accentGreen.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(
                                color: AppColors.accentGreen, width: 0.8),
                          ),
                          child: Text(
                            '${card.price!.toStringAsFixed(0)} MAD',
                            style: GoogleFonts.poppins(
                              color: AppColors.accentGreen,
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  SizedBox(
                    width: double.infinity,
                    height: 30,
                    child: ElevatedButton(
                      onPressed: () => _openBooking(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.accentGreen,
                        foregroundColor: AppColors.bgSecondary,
                        padding: EdgeInsets.zero,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        elevation: 0,
                      ),
                      child: Text(
                        'Book Now',
                        style: GoogleFonts.poppins(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _openBooking() {
    final url = 'https://waveclubs.com/book/${card.id}';
    launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  }
}
