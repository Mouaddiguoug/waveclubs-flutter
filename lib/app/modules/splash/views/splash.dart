import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'package:waveclubs_flutter/res/assets_res.dart';

import '../controllers/splash_controller.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  late final SplashController controller;

  @override
  void initState() {
    super.initState();

    // Initialize controller
    controller = Get.put(SplashController());
  }

  @override
  void dispose() {
    // Optional: delete controller if you don't want it to persist
    Get.delete<SplashController>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF051923),
      body: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.w),
          child: Image.asset(
            AssetsRes.LOGO,
            cacheWidth: 800,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}