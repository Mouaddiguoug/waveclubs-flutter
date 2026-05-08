import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

class DefaultButton extends StatelessWidget {
  final Color background;
  final Color textColor;
  final String text;
  final double borderWidth;
  final double width;
  final String? icon;
  final bool? enabled;
  final double? textSize;
  final bool isLoading;
  final VoidCallback onPress;
  final BorderRadius borderRadius;
  final double height;

  const DefaultButton({
    super.key,
    required this.background,
    required this.textColor,
    required this.width,
    this.enabled,
    this.textSize,
    required this.borderRadius,
    required this.height,
    required this.text,
    required this.onPress,
    this.icon,
    required this.borderWidth,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: ElevatedButton(
        onPressed: enabled == false ? null : onPress,
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(borderRadius: borderRadius),
          backgroundColor:
              enabled == null || enabled == true ? background : Colors.grey,
          elevation: 0,
        ),
        child: !isLoading
            ? Row(
                mainAxisAlignment: icon != null
                    ? MainAxisAlignment.start
                    : MainAxisAlignment.center,
                children: [
                  if (icon != null)
                    Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: Image.asset(icon!, height: 24),
                    ),
                  FittedBox(
                    child: Text(
                      text,
                      style: GoogleFonts.poppins(
                        color: textColor,
                        fontSize: textSize ?? 15.sp,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 2.0,
                      ),
                    ),
                  ),
                ],
              )
            : SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  color: textColor,
                  backgroundColor: Colors.transparent,
                  strokeWidth: 2,
                ),
              ),
      ),
    );
  }
}
