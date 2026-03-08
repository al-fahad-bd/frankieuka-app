import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/app/modules/auth/sign_up/controllers/email_verification_controller.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class OtpField extends StatelessWidget {
  final EmailVerificationController controller;

  const OtpField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // ✅ Responsive field width calculation
    // Total horizontal padding: 20.w (view) + 16.w (field) = 36.w per side
    final screenWidth = MediaQuery.of(context).size.width;
    final availableWidth = screenWidth - (20.w * 2) - (16.w * 2);
    final fieldWidth =
        availableWidth / 7; // Use 7 to allow for spacing between 6 fields

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: PinCodeTextField(
        controller: controller.otpController,
        length: 6,
        obscureText: false,
        cursorColor: isDark ? Colors.white : const Color(0xFF001A51),
        animationType: AnimationType.fade,
        textStyle: TextStyle(
          fontSize: 20.sp,
          fontWeight: FontWeight.w600,
          fontFamily: 'Urbanist',
          color: isDark ? Colors.white : const Color(0xFF001A51),
        ),
        pinTheme: PinTheme(
          shape: PinCodeFieldShape.circle,
          fieldHeight: 50.h,
          fieldWidth: fieldWidth, // ✅ responsive width
          activeFillColor: isDark
              ? const Color(0xFF0E1836)
              : const Color(0xFFE2E2E3),
          inactiveFillColor: isDark
              ? const Color(0xFF0E1836)
              : const Color(0xFFE2E2E3),
          selectedFillColor: isDark
              ? const Color(0xFF0E1836)
              : const Color(0xFFE2E2E3),
          activeColor: const Color(0xFF001A51),
          inactiveColor: const Color(0xFF001A51),
          selectedColor: const Color(0xFFCCA76A),
          borderWidth: 1.5,
        ),
        animationDuration: const Duration(milliseconds: 300),
        backgroundColor: Colors.transparent,
        enableActiveFill: true,
        appContext: context,
        onChanged: (value) {},
      ),
    );
  }
}
