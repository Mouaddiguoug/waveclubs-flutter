import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ionicons/ionicons.dart';
import 'package:sizer/sizer.dart';
import 'package:waveclubs_flutter/app/constants/constant_colors.dart';
import 'package:waveclubs_flutter/app/data/services/auth_service.dart';
import 'package:waveclubs_flutter/app/routes/app_pages.dart';
import '../../../../res/assets_res.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  AuthService authService = Get.find();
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
          style: GoogleFonts.poppins(color: AppColors.white, fontSize: 13.sp),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: GoogleFonts.poppins(
              color: AppColors.textMuted,
              fontSize: 13.sp,
            ),
            prefixIcon: Icon(icon, color: AppColors.textMuted, size: 20),
            suffixIcon: suffix,
            filled: true,
            fillColor: AppColors.bgInput,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(
                color: AppColors.white.withValues(alpha: 0.1),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(
                color: AppColors.white.withValues(alpha: 0.1),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(
                color: AppColors.accentGreen,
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
      backgroundColor: AppColors.bgPrimary,
      body: Stack(
        children: [
          // Main content
          SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 5.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Navigator.of(context).canPop()
                      ? SizedBox(height: 8.h)
                      : SizedBox(height: 3.h),

                  // Title
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 1.w),
                    child: RichText(
                      text: TextSpan(
                        style: GoogleFonts.poppins(
                          color: AppColors.white,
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
                              color: AppColors.white,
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
                        color: AppColors.textSecondary,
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
                              color: AppColors.textMuted,
                              size: 20,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Error message
                  Obx(() {
                    if (authService.errorMessage.value.isEmpty) {
                      return const SizedBox.shrink();
                    }
                    return Padding(
                      padding: EdgeInsets.only(bottom: 1.h),
                      child: Center(
                        child: Text(
                          authService.errorMessage.value,
                          style: GoogleFonts.poppins(
                            color: AppColors.accentSoftRed,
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
                          onPressed: authService.isLoading.value
                              ? null
                              : _handleLogin,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.accentGreen,
                            foregroundColor: AppColors.bgSecondary,
                            disabledBackgroundColor: AppColors.accentGreen
                                .withValues(alpha: 0.5),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            elevation: 0,
                          ),
                          child: authService.isLoading.value
                              ? SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: AppColors.bgSecondary,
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
                          color: AppColors.white.withValues(alpha: 0.15),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4.w),
                        child: Text(
                          "or",
                          style: GoogleFonts.poppins(
                            color: AppColors.textMuted,
                            fontSize: 13.sp,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Divider(
                          color: AppColors.white.withValues(alpha: 0.15),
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
                          AppColors.white,
                          AppColors.bgSecondary,
                          onPressed: () => authService.signInWithApple(),
                        ),
                        _buildSocialBtn(
                          "Continue with Google",
                          Ionicons.logo_google,
                          AppColors.white,
                          AppColors.bgSecondary,
                          onPressed: () => authService.signInWithGoogle(),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 2.h),

                  // Sign up link
                  Center(
                    child: GestureDetector(
                      onTap: () => Get.toNamed(Routes.ONBOARDING_SIGNUP),
                      child: RichText(
                        text: TextSpan(
                          style: GoogleFonts.poppins(
                            color: AppColors.textMuted,
                            fontSize: 14.sp,
                          ),
                          children: [
                            const TextSpan(text: "Don't have an account? "),
                            TextSpan(
                              text: "Sign up",
                              style: GoogleFonts.poppins(
                                color: AppColors.accentGreen,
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

          // Back button — only show if there's a route to go back to
          if (Navigator.of(context).canPop())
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
                        color: AppColors.bgSecondary.withValues(alpha: .7),
                        borderRadius: BorderRadius.circular(20.sp),
                      ),
                      child: Center(
                        child: Icon(
                          Icons.arrow_back_ios_new_rounded,
                          color: AppColors.white,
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
            if (!authService.isLoading.value) {
              return const SizedBox.shrink();
            }
            return Container(
              color: AppColors.bgPrimary.withValues(alpha: 0.38),
              child: const Center(
                child: CircularProgressIndicator(color: AppColors.accentGreen),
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
      authService.errorMessage.value = 'Please enter a valid email.';
      return;
    }
    if (password.isEmpty) {
      authService.errorMessage.value = 'Please enter your password.';
      return;
    }

    authService.login(email: email, password: password);
  }
}
