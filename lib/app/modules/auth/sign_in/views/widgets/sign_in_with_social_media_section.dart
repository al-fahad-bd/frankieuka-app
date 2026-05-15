import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/constants/app_icons.dart';
import '../../../../../../core/utils/utils.dart';

import 'package:frankieuka/app/modules/auth/sign_in/controllers/sign_in_controller.dart';
import 'package:get/get.dart';

class SignInWithSocialMediaSection extends GetView<SignInController> {
  const SignInWithSocialMediaSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final buttonBgColor = isDark ? Colors.transparent : Colors.white;
    final borderColor = isDark
        ? const Color(0xFF323446)
        : const Color(0xFFDCE2E9);
    final textColor = isDark ? Colors.white : const Color(0xFF001A51);

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Utils.primaryButton(
          context: context,
          onTap: () => controller.signInWithApple(),
          height: 50.h,
          radius: 12.r,
          backgroundColor: buttonBgColor,
          borderColor: borderColor,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                AppIcons.apple,
                width: 24.w,
                height: 24.h,
                color: Colors.black,
              ),
              SizedBox(width: 12.w),
              Text(
                'Sign in with Apple',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Urbanist',
                  fontSize: 16.sp,
                  color: textColor,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 16.h),
        Utils.primaryButton(
          context: context,
          height: 50.h,
          onTap: () => controller.signInWithGoogle(),
          radius: 12.r,
          backgroundColor: buttonBgColor,
          borderColor: borderColor,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(AppIcons.google, width: 24.w, height: 24.h),
              SizedBox(width: 12.w),
              Text(
                'Sign in with Google',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Urbanist',
                  fontSize: 16.sp,
                  color: textColor,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 16.h),
        // Utils.primaryButton(
        //   context: context,
        //   onTap: () {},
        //   height: 50.h,
        //   radius: 12.r,
        //   backgroundColor: buttonBgColor,
        //   borderColor: borderColor,
        //   child: Row(
        //     mainAxisAlignment: MainAxisAlignment.center,
        //     children: [
        //       Image.asset(AppIcons.facebook, width: 24.w, height: 24.h),
        //       SizedBox(width: 12.w),
        //       Text(
        //         'Sign in with Facebook',
        //         style: TextStyle(
        //           fontWeight: FontWeight.w600,
        //           fontFamily: 'Urbanist',
        //           fontSize: 16.sp,
        //           color: textColor,
        //         ),
        //       ),
        //     ],
        //   ),
        // ),
      ],
    );
  }
}
