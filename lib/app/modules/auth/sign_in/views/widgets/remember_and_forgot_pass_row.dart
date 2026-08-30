import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../routes/app_pages.dart';
import '../../controllers/sign_in_controller.dart';

class RememberAndForgotPassRow extends StatelessWidget {
  const RememberAndForgotPassRow({super.key, required this.controller});

  final SignInController controller;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Obx(
          () => GestureDetector(
            onTap: () =>
                controller.isRememberMe.value = !controller.isRememberMe.value,
            child: Row(
              children: [
                SizedBox(
                  width: 24,
                  height: 24,
                  child: Checkbox(
                    value: controller.isRememberMe.value,
                    onChanged: (value) =>
                        controller.isRememberMe.value = value!,
                    checkColor: Colors.white,
                    activeColor: const Color(0xFFCCA76A),
                    side: BorderSide(
                      color: isDark
                          ? const Color(0xFF323446)
                          : const Color(0xFFDCE2E9),
                      width: 1.5.w,
                    ),
                  ),
                ),
                SizedBox(width: 8.w),
                Text(
                  'Remember Me',
                  style: TextStyle(
                    fontFamily: 'Urbanist',
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: isDark
                        ? const Color(0xFF8E98FF)
                        : const Color(0xFF001A51),
                  ),
                ),
              ],
            ),
          ),
        ),

        GestureDetector(
          onTap: () {
            Get.toNamed(Routes.FORGOT_PASSWORD);
          },
          child: Text(
            'Forgot password?',
            style: TextStyle(
              fontFamily: 'Urbanist',
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
              color: isDark ? const Color(0xFFCCA76A) : const Color(0xFFFF9F9F),
            ),
          ),
        ),
      ],
    );
  }
}
