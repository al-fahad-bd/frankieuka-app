import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/utils/utils.dart';
import '../controllers/forgot_password_controller.dart';

class ForgotPasswordView extends GetView<ForgotPasswordController> {
  const ForgotPasswordView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: Utils.backButton(),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 16.h,),
                Text(
                  'Forgot Password',
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    fontSize: 32.sp,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'Black Sans',
                    color: AppColors.primaryColor,
                  ),
                ),
                SizedBox(height: 56.h),
                Utils.customTextField(
                  context: context,
                  controller: controller.emailController,
                  radius: 25.r,
                  suffixIcon: Padding(
                    padding: EdgeInsets.only(right: 10.w),
                    child: Image.asset(AppIcons.email, width: 24.w, height: 24.h),
                  ),
                  hintText: 'Email address',
                ),
                SizedBox(height: 40.h,),
                Obx(() => Utils.primaryButton(
                  context: context,
                  title: controller.isLoading.value ? null : 'Send OTP',
                  child: controller.isLoading.value 
                      ? const CircularProgressIndicator(color: Colors.white) 
                      : null,
                  backgroundColor: AppColors.primaryColor,
                  height: 45.h,
                  onTap: controller.isLoading.value ? null : () {
                    controller.forgotPass();
                  },
                )),

              ],
            ),
          ),
        ),
      ),
    );
  }
}
