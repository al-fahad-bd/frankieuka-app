import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/core/constants/app_colors.dart';
import 'package:get/get.dart';

class OtpTimer extends StatelessWidget {
  const OtpTimer({super.key, required this.controller});

  final dynamic controller;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Align(
      alignment: Alignment.center,
      child: Obx(() {
        final isTimerDone = controller.countdown.value == 0;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (!isTimerDone) ...[
              // Countdown Display
              Text(
                controller.formattedTime,
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Urbanist',
                  color: AppColors.primaryColor,
                ),
              ),
              SizedBox(height: 16.h),
              // "Re-send code in" Text
              RichText(
                text: TextSpan(
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Urbanist',
                    color: isDark
                        ? const Color(0xFF8E98FF)
                        : const Color(0xFF717182),
                  ),
                  children: [
                    const TextSpan(text: 'Re-send code in '),
                    // TextSpan(
                    //   text: controller.formattedTime,
                    //   style: const TextStyle(
                    //     fontWeight: FontWeight.w700,
                    //     color: AppColors.primaryColor,
                    //   ),
                    // ),
                  ],
                ),
              ),
            ] else ...[
              // "Didn't receive code?" Text
              Text(
                "Didn’t you received any code ?",
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Urbanist',
                  color: isDark
                      ? const Color(0xFF8E98FF)
                      : const Color(0xFF717182),
                ),
              ),
              SizedBox(height: 12.h),
              // Resend Button
              GestureDetector(
                onTap: () {
                  debugPrint("🔄 Resend Code button clicked");
                  controller.resendCode();
                },
                child: Container(
                  padding: EdgeInsets.symmetric(
                    vertical: 10.h,
                    horizontal: 24.w,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor,
                    borderRadius: BorderRadius.circular(25.r),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primaryColor.withOpacity(0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Text(
                    'Resend code',
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Urbanist',
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ],
        );
      }),
    );
  }
}
