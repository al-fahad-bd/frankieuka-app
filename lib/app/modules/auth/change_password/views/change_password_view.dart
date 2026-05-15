import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/app/modules/auth/change_password/widgets/custom_button.dart';
import 'package:frankieuka/app/modules/auth/change_password/widgets/custom_text_field.dart';
import 'package:frankieuka/core/utils/utils.dart';

import 'package:get/get.dart';

import '../controllers/change_password_controller.dart';

class ChangePasswordView extends GetView<ChangePasswordController> {
  const ChangePasswordView({super.key});
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: isDark
          ? const Color(0xFF000C2B)
          : const Color(0xFFFBFBFB),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Utils.backButton(
          iconColor: isDark ? Colors.white : const Color(0xFF001A51),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Center(
                child: Text(
                  'Change Password',
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'Urbanist',
                    color: isDark ? Colors.white : const Color(0xFF001A51),
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              CustomTextField(
                titleText: 'Old Password',
                hintText: 'Enter your old password',
                textColor: isDark ? Colors.white : const Color(0xFF001A51),
                fillColor: Colors.transparent,
                borderSide: BorderSide(
                  color: isDark ? Colors.white : const Color(0xFF001A51),
                ),
                isPassword: true,
                textEditingController: controller.oldPasswordController,
              ),
              SizedBox(height: 20.h),
              CustomTextField(
                titleText: 'New Password',
                hintText: 'Enter your new password',
                textColor: isDark ? Colors.white : const Color(0xFF001A51),
                fillColor: Colors.transparent,
                borderSide: BorderSide(
                  color: isDark ? Colors.white : const Color(0xFF001A51),
                ),
                isPassword: true,
                textEditingController: controller.newPasswordController,
              ),

              SizedBox(height: 30.h),

              Obx(
                () => CustomButton(
                  text: controller.isLoading.value
                      ? 'Loading...'
                      : 'Change Password',
                  backgroundColor: const Color(0xFFCCA76A),
                  textColor: Colors.white,
                  borderColor: Colors.transparent,
                  onTap: controller.isLoading.value
                      ? null
                      : () {
                          controller.changePassword();
                          Get.back();
                        },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
