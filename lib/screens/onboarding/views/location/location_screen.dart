import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ionicons/ionicons.dart';
import 'package:latlong2/latlong.dart';
import 'package:logger/logger.dart';
import 'package:sizer/sizer.dart';
import 'package:geolocator/geolocator.dart';
import 'package:waveclubs_flutter/res/images_res.dart';
import 'package:waveclubs_flutter/routes/paths.dart';
import 'package:waveclubs_flutter/screens/onboarding/onboarding_controller.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:waveclubs_flutter/data/models/surf_spot.dart';
import 'package:waveclubs_flutter/widgets/default_button.dart';

class LocationScreen extends GetView<OnboardingController> {
  const LocationScreen({super.key});

  Future<void> _requestLocation() async {
    controller.isLoadingLocation.value = true;
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        // Show error or handle logically
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          return;
        }
      }

      Position position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );

      controller.setLocation(position.latitude, position.longitude);
      Get.toNamed(Paths.ONBOARDING_SKILL);
    } catch (e) {
      Logger().i(e);
      Get.snackbar(
        "Location Error",
        "Make sure location services are enabled.",
        colorText: Colors.white,
        backgroundColor: Colors.redAccent,
      );
    } finally {
      controller.isLoadingLocation.value = false;
    }
  }

  List<Marker> _buildSurfSpotMarkers() {
    return globalSurfSpots.map((spot) {
      final isSchool = spot.type == 'school';
      return Marker(
        point: spot.location,
        width: 25.sp,
        height: 25.sp,
        child: Tooltip(
          message: '${spot.name}\n${spot.country}',
          textStyle: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 10.sp,
            fontWeight: FontWeight.w500,
          ),
          child: const Icon(Ionicons.location, color: Colors.red, size: 20),
        ),
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF051923),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: 65.h,
            child: Stack(
              children: [
                FlutterMap(
                  options: MapOptions(
                    initialCenter: LatLng(20, 0),
                    initialZoom: 2,
                  ),
                  children: [
                    TileLayer(
                      urlTemplate:
                          'https://{s}.basemaps.cartocdn.com/dark_all/{z}/{x}/{y}{r}.png',
                      subdomains: const ['a', 'b', 'c', 'd'],
                      userAgentPackageName: 'app.vibelio',
                      tileDisplay: const TileDisplay.fadeIn(),
                    ),
                    MarkerLayer(markers: _buildSurfSpotMarkers()),
                  ],
                ),
                Positioned(
                  top: 6.h,
                  left: 4.w,
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(20.sp),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                          child: GestureDetector(
                            onTap: () {
                              Get.back();
                            },
                            child: Container(
                              width: 30.sp,
                              height: 30.sp,
                              decoration: BoxDecoration(
                                color: const Color(
                                  0xFF051923,
                                ).withValues(alpha: .7),
                                borderRadius: BorderRadius.circular(20.sp),
                              ),
                              child: Center(
                                child: Icon(
                                  Icons.arrow_back_ios_new_rounded,
                                  color: Colors.white,
                                  size: 16,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                Positioned(
                  bottom: 0,
                  child: IgnorePointer(
                    child: Container(
                      width: 100.w,
                      height: 20.h,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            const Color(0xFF050814).withValues(alpha: 0),
                            const Color(0xFF051923),
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Stack(
            children: [
              Positioned(
                top: 5.h,
                child: Image.asset(ImagesRes.COLOR_SHARP_LEFT, width: 100.w),
              ),
              SizedBox(
                height: 35.h,
                child: Center(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        "Find Waves\nNear You",
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 25.sp,
                          fontWeight: FontWeight.w700,
                          height: 1.25,
                          letterSpacing: -0.5,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        "Surf conditions, local clubs,\nand accurate sessions.",
                        style: GoogleFonts.poppins(
                          color: Colors.white70,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                          height: 1.6,
                          letterSpacing: 2.5,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 3.h),
                      Obx(
                        () => DefaultButton(
                          text: "ALLOW LOCATION",
                          onPress: _requestLocation,
                          background: Colors.white,
                          textColor: const Color(0xFF051923),
                          width: 85.w,
                          height: 6.h,
                          borderRadius: BorderRadius.circular(16),
                          borderWidth: 0,
                          isLoading: controller.isLoadingLocation.value,
                          enabled: !controller.isLoadingLocation.value,
                        ),
                      ),
                      SizedBox(height: 1.h),
                      TextButton(
                        onPressed: () {
                          controller.setLocation(0, 0);
                          Get.toNamed(Paths.ONBOARDING_SKILL);
                        },
                        child: Text(
                          "Skip",
                          style: GoogleFonts.poppins(
                            color: Colors.white54,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w400,
                            letterSpacing: 2.0,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
