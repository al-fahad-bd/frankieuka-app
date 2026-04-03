import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/app/modules/auth/sign_in/controllers/sign_in_controller.dart';
import 'package:frankieuka/app/modules/auth/sign_in/views/widgets/remember_and_forgot_pass_row.dart';
import 'package:frankieuka/core/utils/validators.dart';
import 'package:get/get.dart';
import '../../../../../../core/constants/app_icons.dart';
import '../../../../../../core/utils/utils.dart';

class SignInInputSection extends StatelessWidget {
  const SignInInputSection({super.key, required this.controller});

  final SignInController controller;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Form(
      key: controller.formKey,
      child: Column(
        children: [
          Utils.customTextField(
            context: context,
            controller: controller.emailController,
            radius: 30.r,
            suffixIcon: Padding(
              padding: EdgeInsets.only(right: 16.w),
              child: Image.asset(
                AppIcons.email,
                width: 24.w,
                height: 24.h,
                color: isDark ? const Color(0xFF8E98FF) : const Color(0xFF001A51),
              ),
            ),
            hintText: 'Email',
            validator: (value) => Validators.validateEmail(value),
          ),
          16.verticalSpace,
          Obx(
            () => Utils.customTextField(
              context: context,
              controller: controller.passwordController,
              radius: 30.r,
              suffixIcon: GestureDetector(
                onTap: () {
                  controller.togglePasswordVisibility();
                },
                child: Padding(
                  padding: EdgeInsets.only(right: 16.w),
                  child: Image.asset(
                    controller.isPasswordVisible.value
                        ? AppIcons.password
                        : AppIcons.viewOff,
                    width: 24.w,
                    height: 24.h,
                    color: isDark ? const Color(0xFF8E98FF) : const Color(0xFF001A51),
                  ),
                ),
              ),
              hintText: 'New password',
              obscureText: !controller.isPasswordVisible.value,
            ),
          ),
          SizedBox(height: 16.h),
          RememberAndForgotPassRow(controller: controller),
          SizedBox(height: 24.h),
          Obx(
            () => Utils.primaryButton(
              context: context,
              title: !controller.isSignInLoading.value ? 'Sign in' : null,
              child: controller.isSignInLoading.value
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
              backgroundColor: controller.isRememberMe.value
                  ? const Color(0xFFCCA76A)
                  : Colors.grey,
              radius: 25.r,
              height: 50.h,
              onTap: !controller.isRememberMe.value || controller.isSignInLoading.value
                  ? null
                  : () async {
                      await controller.signIn();
                    },
            ),
          ),
        ],
      ),
    );
  }
}
