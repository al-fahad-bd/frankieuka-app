
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/app/modules/auth/sign_up/controllers/email_verification_controller.dart';
import 'package:get/get.dart';


class OtpTimer extends StatelessWidget {
  const OtpTimer({super.key, required this.controller});

  final EmailVerificationController controller;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Align(
      alignment: Alignment.center,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Obx(
            () => Text(
              controller.formattedTime,
              style: TextStyle(
                fontSize: 24.sp,
                fontWeight: FontWeight.w700,
                fontFamily: 'Urbanist',
                color: const Color(0xFFCCA76A),
              ),
            ),
          ),
          SizedBox(height: 56.h),
          Text(
            "Didn’t you received any code ?",
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
              fontFamily: 'Urbanist',
              color: const Color(0xFF8E98FF),
            ),
          ),
          SizedBox(height: 8.h),
          GestureDetector(
            onTap: () {
              controller.resendCode();
            },
            child: const Text(
              'Resend a new code',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                fontFamily: 'Urbanist',
                color: Color(0xFFCCA76A),
              ),
            ),
          ),

          /// timer or resend button
          // Obx(() {
          //   if (controller.countdown.value == 0) {
          //     // Show Resend Code button when timer is 0
          //     return GestureDetector(
          //       onTap: () {
          //         debugPrint("🔄 Resend Code button clicked");
          //         controller.resendCode();
          //       },
          //       child: Container(
          //         padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          //         decoration: BoxDecoration(
          //           color: AppColors.primaryColor,
          //           borderRadius: BorderRadius.circular(8),
          //         ),
          //         child: Text(
          //           'Resend Code',
          //           style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          //             fontWeight: FontWeight.w600,
          //             color: AppColors.primaryColor,
          //           ),
          //         ),
          //       ),
          //     );
          //   } else {
          //     // Show timer when counting down
          //     return RichText(
          //       text: TextSpan(
          //         style: Theme.of(context).textTheme.bodyMedium,
          //         children: [
          //           TextSpan(
          //             text: 'Re-send code in ',
          //           ),
          //           TextSpan(
          //             text: controller.formattedTime,
          //             style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          //                 fontWeight: FontWeight.w600
          //             ),
          //           ),
          //         ],
          //       ),
          //     );
          //   }
          // }),
        ],
      ),
    );
  }

}