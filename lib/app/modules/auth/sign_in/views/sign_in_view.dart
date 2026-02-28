import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/app/modules/auth/sign_in/views/widgets/sign_in_input_section.dart';
import 'package:frankieuka/app/modules/auth/sign_in/views/widgets/sign_in_page_footer.dart';
import 'package:frankieuka/core/constants/app_colors.dart';
import 'package:get/get.dart';
import '../../../../../core/utils/utils.dart';
import '../controllers/sign_in_controller.dart';

class SignInView extends GetView<SignInController> {
  const SignInView({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF000C2B) : const Color(0xFFFBFBFB),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: EdgeInsets.only(top: 20.h),
                  ),
                ),
                SizedBox(height: 40.h),
                Text(
                  'Sign in',
                  style: TextStyle(
                    fontSize: 32.sp,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'Urbanist',
                    color: isDark ? Colors.white : const Color(0xFF001A51),
                  ),
                ),
                SizedBox(height: 56.h),
                SignInInputSection(controller: controller),
                SizedBox(height: 16.h,),
                SignInPageFooter(),
                SizedBox(height: 40.h,),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
