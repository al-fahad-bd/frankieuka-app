import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lavishly/app/modules/auth/forgot_password/controllers/reset_password_controller.dart';
import 'package:lavishly/core/constants/app_colors.dart';
import 'package:lavishly/core/constants/app_icons.dart';
import 'package:lavishly/core/utils/utils.dart';

class CreateNewPassword extends StatefulWidget {
  const CreateNewPassword({super.key});

  @override
  State<CreateNewPassword> createState() => _CreateNewPasswordState();
}

class _CreateNewPasswordState extends State<CreateNewPassword> {
  late final ResetPasswordController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.put(ResetPasswordController());
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark
          ? const Color(0xFF000C2B)
          : const Color(0xFFFBFBFB),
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
                  'Create New Password',
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    fontSize: 32.sp,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'Urbanist',
                    color: isDark ? Colors.white : const Color(0xFF001A51),
                  ),
                ),
                SizedBox(height: 56.h),
                Obx(
                  () => Utils.customTextField(
                    context: context,
                    controller: controller.passwordController,
                    radius: 25.r,
                    obscureText: !controller.isPasswordVisible.value,
                    suffixIcon: GestureDetector(
                      onTap: controller.togglePasswordVisibility,
                      child: Padding(
                        padding: EdgeInsets.only(right: 10.w),
                        child: Image.asset(
                          controller.isPasswordVisible.value
                              ? AppIcons.password
                              : AppIcons.viewOff,
                          width: 24.w,
                          height: 24.h,
                          color: isDark
                              ? const Color(0xFF8E98FF)
                              : const Color(0xFF001A51),
                        ),
                      ),
                    ),
                    hintText: 'New Password',
                  ),
                ),
                SizedBox(height: 24.h),
                Obx(
                  () => Utils.customTextField(
                    context: context,
                    controller: controller.confirmPasswordController,
                    radius: 25.r,
                    obscureText: !controller.isConfirmPasswordVisible.value,
                    suffixIcon: GestureDetector(
                      onTap: controller.toggleConfirmPasswordVisibility,
                      child: Padding(
                        padding: EdgeInsets.only(right: 10.w),
                        child: Image.asset(
                          controller.isConfirmPasswordVisible.value
                              ? AppIcons.password
                              : AppIcons.viewOff,
                          width: 24.w,
                          height: 24.h,
                          color: isDark
                              ? const Color(0xFF8E98FF)
                              : const Color(0xFF001A51),
                        ),
                      ),
                    ),
                    hintText: 'Confirm Password',
                  ),
                ),
                SizedBox(height: 40.h),
                Obx(
                  () => Utils.primaryButton(
                    context: context,
                    title: controller.isLoading.value ? null : 'Reset Password',
                    child: controller.isLoading.value
                        ? const CircularProgressIndicator(color: Colors.white)
                        : null,
                    backgroundColor: AppColors.primaryColor,
                    height: 45.h,
                    onTap: controller.isLoading.value
                        ? null
                        : () {
                            controller.resetPassword();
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
