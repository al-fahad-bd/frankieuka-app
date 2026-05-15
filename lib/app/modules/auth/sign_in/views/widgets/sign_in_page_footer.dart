
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/app/modules/auth/sign_in/views/widgets/sign_in_with_social_media_section.dart';
import 'package:get/get.dart';

import '../../../../../routes/app_pages.dart';





class SignInPageFooter extends StatelessWidget {
  const SignInPageFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Center(
          child: RichText(
            text: TextSpan(
              style: TextStyle(
                fontFamily: 'Urbanist',
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
                color: isDark ? const Color(0xFFE2E2E3) : const Color(0xFF717182),
              ),
              children: <TextSpan>[
                const TextSpan(text: 'Don’t have an account? '),
                TextSpan(
                  text: 'Sign up',
                  style: const TextStyle(
                    color: Color(0xFFCCA76A),
                    fontWeight: FontWeight.w600,
                  ),
                  recognizer: TapGestureRecognizer()
                    ..onTap = () {
                      Get.toNamed(Routes.SIGN_UP);
                    },
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 24.h),
        Row(
          children: [
            Expanded(
              child: Divider(
                color: isDark ? const Color(0xFF323446) : const Color(0xFFDCE2E9),
                thickness: 1,
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Text(
                'Or',
                style: TextStyle(
                  fontFamily: 'Urbanist',
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: isDark ? Colors.white : const Color(0xFF001A51),
                ),
              ),
            ),
            Expanded(
              child: Divider(
                color: isDark ? const Color(0xFF323446) : const Color(0xFFDCE2E9),
                thickness: 1,
              ),
            ),
          ],
        ),
        SizedBox(height: 24.h),
        const SignInWithSocialMediaSection(),
      ],
    );
  }
}