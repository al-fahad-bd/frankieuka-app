import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/app/modules/auth/forgot_password/controllers/forgot_email_vari_controller.dart';
import 'package:frankieuka/app/modules/auth/sign_up/views/widgets/otp_fields.dart';
import 'package:frankieuka/app/modules/auth/sign_up/views/widgets/otp_timer.dart';
import 'package:frankieuka/core/utils/utils.dart';
import 'package:get/get.dart';
import '../../../../../core/constants/app_icons.dart';

class ForgotEmailVarification extends StatefulWidget {
  const ForgotEmailVarification({super.key});

  @override
  State<ForgotEmailVarification> createState() => _ForgotEmailVarificationState();
}

class _ForgotEmailVarificationState extends State<ForgotEmailVarification> {
  // We use Get.put here because this view might not have a binding defined in the route
  // or it's navigated to directly using Get.to().
  late final ForgotEmailVariController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.put(ForgotEmailVariController());
  }

  @override
  void dispose() {
    super.dispose();
    Get.delete<ForgotEmailVariController>();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF000C2B) : const Color(0xFFFBFBFB),
      appBar: AppBar(
        leading: Utils.backButton(
          iconColor: isDark ? Colors.white : const Color(0xFF001A51),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 16.h),
                Text(
                  'Verify OTP',
                  style: TextStyle(
                    fontSize: 32.sp,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'Urbanist',
                    color: isDark ? Colors.white : const Color(0xFF001A51),
                    letterSpacing: -0.5,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  'Enter your OTP code here',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400,
                    fontFamily: 'Urbanist',
                    color: isDark ? const Color(0xFFC4C4C7) : const Color(0xFF717182),
                  ),
                ),
                SizedBox(height: 56.h),
                // Reusing OTP fields from Sign Up module
                OtpField(controller: controller as dynamic), 
                SizedBox(height: 40.h),
                Image.asset(
                  AppIcons.timer,
                  width: 54.w,
                  height: 54.h,
                  color: isDark ? const Color(0xFF8E98FF) : const Color(0xFF001A51),
                ),
                SizedBox(height: 16.h),
                // Reusing OTP timer from Sign Up module
                OtpTimer(controller: controller as dynamic),
                SizedBox(height: 56.h),
                Obx(
                  () => Utils.primaryButton(
                    context: context,
                    title: !controller.isLoading.value ? 'Verify' : null,
                    child: controller.isLoading.value
                        ? const Center(
                            child: CircularProgressIndicator(
                              color: Colors.white,
                            ),
                          )
                        : null,
                    backgroundColor: const Color(0xFFCCA76A),
                    radius: 25.r,
                    height: 50.h,
                    onTap: controller.isLoading.value
                        ? null
                        : () async {
                            await controller.verifyOtp();
                          },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}