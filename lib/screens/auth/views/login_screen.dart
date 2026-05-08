import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ionicons/ionicons.dart';
import 'package:sizer/sizer.dart';
import 'package:waveclubs_flutter/data/controllers/auth_controller.dart';
import 'package:waveclubs_flutter/res/images_res.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final AuthController _authController = Get.find<AuthController>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    bool obscure = false,
    Widget? suffix,
    TextInputType? keyboardType,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: 1.5.h),
      child: SizedBox(
        width: 90.w,
        child: TextField(
          controller: controller,
          obscureText: obscure,
          keyboardType: keyboardType,
          style: GoogleFonts.poppins(color: Colors.white, fontSize: 13.sp),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: GoogleFonts.poppins(
              color: Colors.white38,
              fontSize: 13.sp,
            ),
            prefixIcon: Icon(icon, color: Colors.white38, size: 20),
            suffixIcon: suffix,
            filled: true,
            fillColor: Colors.white.withValues(alpha: 0.06),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(
                color: Colors.white.withValues(alpha: 0.1),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(
                color: Colors.white.withValues(alpha: 0.1),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(
                color: Color(0xFF00D4AA),
                width: 1.5,
              ),
            ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: 4.w,
              vertical: 1.8.h,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSocialBtn(
    String text,
    IconData icon,
    Color bg,
    Color fg, {
    Color? borderColor,
    VoidCallback? onPressed,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: 1.5.h),
      child: SizedBox(
        width: 90.w,
        height: 6.h,
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: bg,
            foregroundColor: fg,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: borderColor != null
                  ? BorderSide(color: borderColor, width: 1)
                  : BorderSide.none,
            ),
            elevation: 0,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: fg, size: 22),
              SizedBox(width: 3.w),
              Text(
                text,
                style: GoogleFonts.poppins(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: fg,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF051923),
      body: Stack(
        children: [
          // Background gradients
          Positioned(
            top: 2.h,
            left: 0,
            child: Image.asset(ImagesRes.COLOR_SHARP_LEFT, width: 100.w),
          ),
          Positioned(
            top: 0.h,
            right: 0,
            child: Image.asset(ImagesRes.COLOR_SHARP_RIGHT, width: 100.w),
          ),

          // Main content
          SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 5.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 8.h),

                  // Title
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 1.w),
                    child: RichText(
                      text: TextSpan(
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 25.sp,
                          fontWeight: FontWeight.w700,
                          height: 1.25,
                          letterSpacing: -0.5,
                        ),
                        children: [
                          const TextSpan(text: "Welcome\n"),
                          TextSpan(
                            text: "Back",
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: 25.sp,
                              fontWeight: FontWeight.w700,
                              height: 1.25,
                              letterSpacing: -0.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 1.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 1.w),
                    child: Text(
                      "Sign in to continue your\nsurf journey.",
                      style: GoogleFonts.poppins(
                        color: Colors.white54,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                        height: 1.5,
                      ),
                    ),
                  ),

                  SizedBox(height: 2.5.h),

                  // Email login form
                  Center(
                    child: Column(
                      children: [
                        _buildTextField(
                          controller: _emailController,
                          hint: "Email",
                          icon: Ionicons.mail_outline,
                          keyboardType: TextInputType.emailAddress,
                        ),
                        _buildTextField(
                          controller: _passwordController,
                          hint: "Password",
                          icon: Ionicons.lock_closed_outline,
                          obscure: _obscurePassword,
                          suffix: GestureDetector(
                            onTap: () => setState(
                              () => _obscurePassword = !_obscurePassword,
                            ),
                            child: Icon(
                              _obscurePassword
                                  ? Ionicons.eye_off_outline
                                  : Ionicons.eye_outline,
                              color: Colors.white38,
                              size: 20,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Error message
                  Obx(() {
                    if (_authController.errorMessage.value.isEmpty) {
                      return const SizedBox.shrink();
                    }
                    return Padding(
                      padding: EdgeInsets.only(bottom: 1.h),
                      child: Center(
                        child: Text(
                          _authController.errorMessage.value,
                          style: GoogleFonts.poppins(
                            color: Colors.redAccent,
                            fontSize: 12.sp,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    );
                  }),

                  SizedBox(height: 1.h),

                  // Sign In button
                  Center(
                    child: Obx(() {
                      return SizedBox(
                        width: 90.w,
                        height: 6.h,
                        child: ElevatedButton(
                          onPressed: _authController.isLoading.value
                              ? null
                              : _handleLogin,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF00D4AA),
                            foregroundColor: const Color(0xFF051923),
                            disabledBackgroundColor: const Color(
                              0xFF00D4AA,
                            ).withValues(alpha: 0.5),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            elevation: 0,
                          ),
                          child: _authController.isLoading.value
                              ? SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: const Color(0xFF051923),
                                  ),
                                )
                              : Text(
                                  "Sign In",
                                  style: GoogleFonts.poppins(
                                    fontSize: 15.sp,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                        ),
                      );
                    }),
                  ),

                  SizedBox(height: 2.5.h),

                  // "or" divider
                  Row(
                    children: [
                      Expanded(
                        child: Divider(
                          color: Colors.white.withValues(alpha: 0.15),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4.w),
                        child: Text(
                          "or",
                          style: GoogleFonts.poppins(
                            color: Colors.white38,
                            fontSize: 13.sp,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Divider(
                          color: Colors.white.withValues(alpha: 0.15),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 3.h),

                  Center(
                    child: Column(
                      children: [
                        _buildSocialBtn(
                          "Continue with Apple",
                          Ionicons.logo_apple,
                          Colors.white,
                          const Color(0xFF051923),
                          onPressed: () => _authController.signInWithApple(),
                        ),
                        _buildSocialBtn(
                          "Continue with Google",
                          Ionicons.logo_google,
                          Colors.white,
                          const Color(0xFF051923),
                          onPressed: () => _authController.signInWithGoogle(),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 2.h),

                  // Sign up link
                  Center(
                    child: GestureDetector(
                      onTap: () => Get.back(),
                      child: RichText(
                        text: TextSpan(
                          style: GoogleFonts.poppins(
                            color: Colors.white38,
                            fontSize: 14.sp,
                          ),
                          children: [
                            const TextSpan(text: "Don't have an account? "),
                            TextSpan(
                              text: "Sign up",
                              style: GoogleFonts.poppins(
                                color: const Color(0xFF00D4AA),
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 4.h),
                ],
              ),
            ),
          ),

          // Back button
          Positioned(
            top: 6.h,
            left: 4.w,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20.sp),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                child: GestureDetector(
                  onTap: () => Get.back(),
                  child: Container(
                    width: 30.sp,
                    height: 30.sp,
                    decoration: BoxDecoration(
                      color: const Color(0xFF051923).withValues(alpha: .7),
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
          ),

          // Loading overlay
          Obx(() {
            if (!_authController.isLoading.value) {
              return const SizedBox.shrink();
            }
            return Container(
              color: Colors.black38,
              child: const Center(
                child: CircularProgressIndicator(color: Color(0xFF00D4AA)),
              ),
            );
          }),
        ],
      ),
    );
  }

  void _handleLogin() {
    final email = _emailController.text.trim();
    final password = _passwordController.text;

    if (!GetUtils.isEmail(email)) {
      _authController.errorMessage.value = 'Please enter a valid email.';
      return;
    }
    if (password.isEmpty) {
      _authController.errorMessage.value = 'Please enter your password.';
      return;
    }

    _authController.login(email: email, password: password);
  }
}
