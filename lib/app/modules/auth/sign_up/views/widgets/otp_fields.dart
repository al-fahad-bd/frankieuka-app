import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/app/modules/auth/sign_up/controllers/email_verification_controller.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '../../../../../../core/constants/app_colors.dart';


class OtpField extends StatelessWidget {
  // final TextEditingController controller;
  final EmailVerificationController controller;

  const OtpField({
    super.key, required this.controller,
    // required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: PinCodeTextField(
        controller: controller.otpController,
        length: 4,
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
          fieldHeight: 56.h,
          fieldWidth: 56.w,
          activeFillColor: isDark ? const Color(0xFF0E1836) : const Color(0xFFE2E2E3),
          inactiveFillColor: isDark ? const Color(0xFF0E1836) : const Color(0xFFE2E2E3),
          selectedFillColor: isDark ? const Color(0xFF0E1836) : const Color(0xFFE2E2E3),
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