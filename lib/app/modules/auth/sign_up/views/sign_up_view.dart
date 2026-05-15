import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/app/modules/auth/sign_up/views/widgets/sign_up_page_footer.dart';
import 'package:frankieuka/core/utils/utils.dart';
import 'package:frankieuka/core/utils/validators.dart';
import 'package:get/get.dart';
import '../../../../../core/constants/app_icons.dart';
import 'widgets/user_roles_bar.dart';
import '../controllers/sign_up_controller.dart';

class SignUpView extends GetView<SignUpController> {
  const SignUpView({super.key});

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
        scrolledUnderElevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
          statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: SingleChildScrollView(
            child: Form(
              key: controller.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 16.h),
                  Text(
                    'Create an Account',
                    style: TextStyle(
                      fontSize: 32.sp,
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Urbanist',
                      color: isDark ? Colors.white : const Color(0xFF001A51),
                      letterSpacing: -0.5,
                    ),
                  ),
                  SizedBox(height: 56.h),
                  UserRolesBar(controller: controller),
                  16.verticalSpace,
                  Utils.customTextField(
                    context: context,
                    controller: controller.emailController,
                    radius: 30.r,
                    validator: (value) => Validators.validateEmail(value),
                    suffixIcon: Padding(
                      padding: EdgeInsets.only(right: 16.w),
                      child: Image.asset(
                        AppIcons.email,
                        width: 5.w,
                        height: 5.h,
                        color: isDark
                            ? const Color(0xFF8E98FF)
                            : const Color(0xFF001A51),
                      ),
                    ),
                    hintText: 'Email address',
                  ),
                  SizedBox(height: 24.h),
                  Obx(
                    () => Utils.primaryButton(
                      context: context,
                      title: !controller.isSignUpLoading.value
                          ? 'Sign up'
                          : null,
                      child: controller.isSignUpLoading.value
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
                      height: 50.h,
                      radius: 25.r,
                      onTap: controller.isSignUpLoading.value
                          ? () {}
                          : () async {
                              if (controller.selectedUserRole.isEmpty) {
                                Get.snackbar(
                                  'Alert!',
                                  'Select user role',
                                  colorText: Colors.white,
                                  backgroundColor: Colors.redAccent,
                                );
                              } else {
                                await controller.signUp();
                              }
                            },
                    ),
                  ),
                  SizedBox(height: 16.h),
                  const SignUpPageFooter(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
