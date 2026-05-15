
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/app/modules/auth/sign_in/views/widgets/sign_in_with_social_media_section.dart';
import 'package:get/get.dart';
import '../../../../../../core/constants/app_colors.dart';
import '../../../../../routes/app_pages.dart';

class SignUpPageFooter extends StatelessWidget {
  const SignUpPageFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? AppColors.white : const Color(0xFF001A51);

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(
            child: RichText(
              text: TextSpan(
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: textColor,
                      fontWeight: FontWeight.w500,
                    ),
                children: <TextSpan>[
                  const TextSpan(text: 'Already have an account?'),
                  TextSpan(
                    text: ' Sign in',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppColors.primaryColor,
                          fontWeight: FontWeight.w500,
                        ),
                    recognizer:
                        TapGestureRecognizer()
                          ..onTap = () {
                            Get.offAllNamed(Routes.SIGN_IN);
                          },
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 24.h),
          Row(
            spacing: 16.w,
            children: [
              Expanded(
                child: Container(height: 1, color: AppColors.inputTextColor),
              ),
              Text(
                'Or',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: textColor,
                    ),
              ),
              Expanded(
                child: Container(height: 1, color: AppColors.inputTextColor),
              ),
            ],
          ),
          SizedBox(height: 24.h),
          SignInWithSocialMediaSection(),
        ],
      ),
    );
  }
}