import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lavishly/app/modules/auth/sign_up/controllers/email_verification_controller.dart';
import 'package:lavishly/app/modules/auth/sign_up/views/widgets/otp_fields.dart';
import 'package:lavishly/app/modules/auth/sign_up/views/widgets/otp_timer.dart';
import 'package:lavishly/core/utils/utils.dart';
import 'package:get/get.dart';
import '../../../../../../core/constants/app_icons.dart';

class EmailVerificationView extends StatefulWidget {
  const EmailVerificationView({super.key});

  @override
  State<EmailVerificationView> createState() => _EmailVerificationViewState();
}

class _EmailVerificationViewState extends State<EmailVerificationView> {
  final controller = Get.find<EmailVerificationController>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.startTimer();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark
          ? const Color(0xFF000C2B)
          : const Color(0xFFFBFBFB),
      appBar: AppBar(
        // leading: Utils.backButton(
        //   iconColor: isDark ? Colors.white : const Color(0xFF001A51),
        // ),
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: isDark ? Colors.white : const Color(0xFF001A51),
          ),
          onPressed: () {
            Get.back();
          },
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
                  'Email Verification',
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
                  'We have sent a verification code to',
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w400,
                    fontFamily: 'Urbanist',
                    color: isDark
                        ? const Color(0xFFC4C4C7)
                        : const Color(0xFF717182),
                  ),
                  textAlign: TextAlign.center,
                ),
                if (controller.userEmail.isNotEmpty) ...[
                  SizedBox(height: 12.h),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 8.h,
                    ),
                    decoration: BoxDecoration(
                      color: isDark
                          ? const Color(0xFF1E293B)
                          : const Color(0xFFF1F5F9),
                      borderRadius: BorderRadius.circular(20.r),
                      border: Border.all(
                        color: isDark
                            ? const Color(0xFF334155)
                            : const Color(0xFFE2E8F0),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.mark_email_read_outlined,
                          size: 18.r,
                          color: const Color(0xFFCCA76A),
                        ),
                        SizedBox(width: 8.w),
                        Text(
                          controller.userEmail,
                          style: TextStyle(
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'Urbanist',
                            color: isDark
                                ? Colors.white
                                : const Color(0xFF001A51),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                SizedBox(height: 40.h),
                OtpField(controller: controller),
                SizedBox(height: 40.h),
                Image.asset(
                  AppIcons.timer,
                  width: 54.w,
                  height: 54.h,
                  color: isDark
                      ? const Color(0xFF8E98FF)
                      : const Color(0xFF001A51),
                ),
                SizedBox(height: 16.h),
                OtpTimer(controller: controller),
                SizedBox(height: 56.h),
                Obx(
                  () => Utils.primaryButton(
                    context: context,
                    title: !controller.isLoading.value ? 'Submit' : null,
                    child: controller.isLoading.value
                        ? Center(
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              constraints: BoxConstraints(
                                maxHeight: 24.h,
                                maxWidth: 24.w,
                                minHeight: 20.h,
                                minWidth: 20.w,
                              ),
                            ),
                          )
                        : null,
                    backgroundColor: const Color(0xFFCCA76A),
                    radius: 25.r,
                    height: 50.h,
                    onTap: controller.isLoading.value
                        ? () {}
                        : () async {
                            await controller.verifyEmail();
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
