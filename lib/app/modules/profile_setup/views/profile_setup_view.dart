import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/app/modules/auth/sign_up/controllers/sign_up_controller.dart';
import 'package:frankieuka/app/modules/profile_setup/views/widgets/profile_image_setup_section.dart';
import 'package:frankieuka/app/modules/profile_setup/views/widgets/profile_setup_input_fields.dart';
import 'package:frankieuka/app/modules/profile_setup/views/widgets/terms_checkbox_widget.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/utils.dart';
import '../../../routes/app_pages.dart';
import '../controllers/profile_setup_controller.dart';

class ProfileSetupView extends GetView<ProfileSetupController> {
  const ProfileSetupView({super.key});

  @override
  Widget build(BuildContext context) {
    final signUpController = Get.find<SignUpController>();
    final userRole = signUpController.userRole;
    final isClient = userRole == 'CLIENT';
    debugPrint('User role: $userRole');
    return Scaffold(
      appBar: AppBar(
        leading: Utils.backButton(
          onTapAction: () {
            Get.offAllNamed(Routes.PARENT_SCREEN);
          },
        ),
        title: Text(
          'Profile Setup',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            // fontSize: 32.sp,
            fontWeight: FontWeight.w700,
            fontFamily: 'Black Sans',
            color: AppColors.primaryColor,
          ),
        ),
        backgroundColor: AppColors.lightBackgroundColor,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              isClient
                  ? ProfileImageSetupSection(controller: controller)
                  // ? SizedBox.shrink()
                  : ProfileImageSetupSection(controller: controller),
              16.h.verticalSpace,
              ProfileSetupInputFields(controller: controller),
              SizedBox(height: 16.h),
              TermsCheckboxWidget(controller: controller),
              SizedBox(height: 30.h),
              Obx(() {
                final loading = controller.isLoading.value;
                return Utils.primaryButton(
                  context: context,
                  title: loading ? null : 'Continue',
                  child: loading
                      ? CircularProgressIndicator(
                          color: AppColors.backgroundColor,
                        )
                      : null,
                  backgroundColor: controller.isChecked.value
                      ? AppColors.primaryColor
                      : Colors.grey,
                  height: 45.h,
                  onTap: !controller.isChecked.value || loading
                      ? null
                      : () {
                          controller.submitProfile();
                        },
                );
              }),
              SizedBox(height: 56.h),
            ],
          ),
        ),
      ),
    );
  }
}
