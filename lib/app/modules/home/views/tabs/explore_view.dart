import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ionicons/ionicons.dart';
import 'package:logger/logger.dart';
import 'package:sizer/sizer.dart';
import 'package:waveclubs_flutter/app/constants/constant_colors.dart';
import 'package:waveclubs_flutter/app/data/services/data_service.dart';

import '../../../../../res/assets_res.dart';
import '../../../../data/services/explore_chat_service.dart';
import '../../../../widgets/cards/category_item_card.dart';
import '../../../../widgets/cards/recommendation_card.dart';
import '../../../../widgets/chat/explore_chat_bubble.dart';
import '../../controllers/explore_chat_controller.dart';

class ExploreView extends StatelessWidget {
  const ExploreView({super.key});

  @override
  Widget build(BuildContext context) {
    final dataService = Get.find<DataService>();
    final chatCtrl = Get.find<ExploreChatController>();

    return Scaffold(
      backgroundColor: AppColors.bgSecondary,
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
              SizedBox(height: 6.h),

              // ── Body ────────────────────────────────────────────────────
              Expanded(child: _ChatBody(ctrl: chatCtrl)),
            ],
          ),
        ],
      ),
    );
  }
}

// ── Chat body ──────────────────────────────────────────────────────────────────

class _ChatBody extends StatelessWidget {
  final ExploreChatController ctrl;
  const _ChatBody({required this.ctrl});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Main area — welcome state when empty, messages when active
        Expanded(
          child: Obx(() {
            if (ctrl.messages.isEmpty) {
              return _WelcomeView(ctrl: ctrl);
            }
            return Column(
              children: [
                Image.asset(AssetsRes.LOGO, width: 60.w),
                SizedBox(
                  width: 100.w,
                  height: 65.h,
                  child: ListView.builder(
                    controller: ctrl.scrollController,
                    padding: EdgeInsets.fromLTRB(5.w, 1.h, 5.w, 2.h),
                    itemCount: ctrl.messages.length,
                    itemBuilder: (_, i) =>
                        ExploreChatBubble(message: ctrl.messages[i]),
                  ),
                ),
              ],
            );
          }),
        ),

        // Typing indicator
        Obx(() {
          if (!ctrl.isTyping) return const SizedBox.shrink();
          return Padding(
            padding: EdgeInsets.only(left: 5.w, bottom: 0.5.h),
            child: Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: AppColors.accentGreen,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.waves, color: Colors.white, size: 18),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                  decoration: const BoxDecoration(
                    color: AppColors.bgCard,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(4),
                      topRight: Radius.circular(18),
                      bottomLeft: Radius.circular(18),
                      bottomRight: Radius.circular(18),
                    ),
                  ),
                  child: const _TypingDots(),
                ),
              ],
            ),
          );
        }),

        _ChatInputBar(ctrl: ctrl),
      ],
    );
  }
}

// ── Welcome / empty state ─────────────────────────────────────────────────────

const _kTopics = [
  _Topic('Best spots\nnearby', Ionicons.location_outline),
  _Topic('Beginner\nlessons', Ionicons.water_outline),
  _Topic('Group\nsessions', Ionicons.people_outline),
  _Topic('Rental\ngear', Ionicons.bicycle_outline),
];

class _WelcomeView extends StatelessWidget {
  final ExploreChatController ctrl;
  const _WelcomeView({required this.ctrl});

  IconData _iconFor(String s) {
    final l = s.toLowerCase();
    if (l.contains('sunset') || l.contains('sun'))
      return Ionicons.sunny_outline;
    if (l.contains('lesson') || l.contains('beginner'))
      return Ionicons.water_outline;
    if (l.contains('group') || l.contains('session'))
      return Ionicons.people_outline;
    if (l.contains('near') || l.contains('spot'))
      return Ionicons.location_outline;
    if (l.contains('mad') || l.contains('price') || l.contains('budget'))
      return Ionicons.cash_outline;
    if (l.contains('advanced')) return Ionicons.flash_outline;
    return Ionicons.chatbubble_ellipses_outline;
  }

  @override
  Widget build(BuildContext context) {
    final dataService = Get.find<DataService>();
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(5.w, 2.h, 5.w, 20.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(AssetsRes.ICON_LOGO, width: 15.w),
          SizedBox(height: 2.h),
          // Greeting
          Obx(
            () => Text(
              'Hi, ${dataService.userFirstName}!',
              style: GoogleFonts.poppins(
                color: AppColors.white,
                fontSize: 22.sp,
                fontWeight: FontWeight.w700,
                height: 1.2,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          Text(
            'How can I help you?',
            style: GoogleFonts.poppins(
              color: AppColors.white,
              fontSize: 22.sp,
              fontWeight: FontWeight.w700,
              height: 1.3,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 0.8.h),
          Text(
            'Your surf assistant is ready',
            style: GoogleFonts.poppins(
              color: AppColors.textSecondary,
              fontSize: 14.sp,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 3.h),
          // Quick suggestion chips
          Wrap(
            spacing: 8,
            runSpacing: 10,
            alignment: WrapAlignment.center,
            children: ctrl.quickSuggestions.map((s) {
              return GestureDetector(
                onTap: () => ctrl.sendQuickSuggestion(s),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 9,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.bgCard,
                    borderRadius: BorderRadius.circular(25),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.08),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        _iconFor(s),
                        color: AppColors.textSecondary,
                        size: 16,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        s,
                        style: GoogleFonts.poppins(
                          color: AppColors.textPrimary,
                          fontSize: 13.sp,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
          SizedBox(height: 3.5.h),
          // Popular topics header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Popular topics',
                style: GoogleFonts.poppins(
                  color: AppColors.white,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          SizedBox(height: 3.h),
          // Topic cards
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            padding: EdgeInsets.zero,
            childAspectRatio: 1.5,
            children: _kTopics.map((topic) {
              return GestureDetector(
                onTap: () =>
                    ctrl.sendQuickSuggestion(topic.label.replaceAll('\n', ' ')),
                child: Container(
                  padding: EdgeInsets.all(4.w),
                  decoration: BoxDecoration(
                    color: AppColors.bgCard,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.06),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: AppColors.bgElevated,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          topic.icon,
                          color: AppColors.textSecondary,
                          size: 17,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        topic.label,
                        style: GoogleFonts.poppins(
                          color: AppColors.textPrimary,
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w500,
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

// ── Input bar ─────────────────────────────────────────────────────────────────

class _ChatInputBar extends StatelessWidget {
  final ExploreChatController ctrl;
  const _ChatInputBar({required this.ctrl});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        padding: EdgeInsets.fromLTRB(4.w, 1.h, 4.w, 12.h),
        decoration: BoxDecoration(
          color: AppColors.bgSecondary,
          border: Border(
            top: BorderSide(color: Colors.white.withValues(alpha: 0.07)),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.bgCard,
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.08),
                  ),
                ),
                padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.1.h),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: TextField(
                        controller: ctrl.textController,
                        style: GoogleFonts.poppins(
                          color: AppColors.white,
                          fontSize: 13.sp,
                        ),
                        decoration: InputDecoration(
                          hintText: 'Type a message...',
                          hintStyle: GoogleFonts.poppins(
                            color: AppColors.textMuted,
                            fontSize: 13.sp,
                          ),
                          border: InputBorder.none,
                          isDense: true,
                          contentPadding: EdgeInsets.zero,
                        ),
                        onSubmitted: (_) => ctrl.sendMessage(),
                        textInputAction: TextInputAction.send,
                        maxLines: null,
                      ),
                    ),
                    SizedBox(width: 2.w),
                    Obx(() {
                      final hasText = ctrl.inputText.value.trim().isNotEmpty;
                      return Icon(
                        Icons.mic_none_rounded,
                        color: hasText
                            ? Colors.transparent
                            : AppColors.textMuted,
                        size: 20,
                      );
                    }),
                  ],
                ),
              ),
            ),
            SizedBox(width: 2.5.w),
            Obx(() {
              final hasText = ctrl.inputText.value.trim().isNotEmpty;
              return GestureDetector(
                onTap: hasText ? ctrl.sendMessage : null,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 25.sp,
                  height: 25.sp,
                  decoration: BoxDecoration(
                    color: hasText ? AppColors.accentGreen : AppColors.bgCard,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: hasText
                          ? Colors.transparent
                          : Colors.white.withValues(alpha: 0.08),
                    ),
                  ),
                  child: Icon(
                    Icons.arrow_upward_rounded,
                    color: hasText
                        ? AppColors.bgSecondary
                        : AppColors.textMuted,
                    size: 22,
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

class _TypingDots extends StatefulWidget {
  const _TypingDots();

  @override
  State<_TypingDots> createState() => _TypingDotsState();
}

class _TypingDotsState extends State<_TypingDots>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (_, __) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(3, (i) {
            final offset = i / 3;
            final value = (_controller.value - offset).clamp(0.0, 1.0);
            final opacity = (value < 0.5 ? value * 2 : (1 - value) * 2).clamp(
              0.3,
              1.0,
            );
            return Padding(
              padding: EdgeInsets.only(right: i < 2 ? 4.0 : 0),
              child: Opacity(
                opacity: opacity,
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(
                    color: AppColors.accentGreen,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            );
          }),
        );
      },
    );
  }
}

class _Topic {
  final String label;
  final IconData icon;
  const _Topic(this.label, this.icon);
}
