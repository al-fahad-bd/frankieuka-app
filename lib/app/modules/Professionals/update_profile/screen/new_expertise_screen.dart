import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/app/modules/Professionals/update_profile/controller/update_profile_controller.dart';
import 'package:frankieuka/core/constants/app_colors.dart';
import 'package:frankieuka/core/utils/utils.dart';
import 'package:get/get.dart';

class NewExpertiseScreen extends StatelessWidget {
  NewExpertiseScreen({super.key});
  final UpdateProfileController controller = Get.put(UpdateProfileController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leading: Utils.backButton(),
        title: Text(
          'Expertise',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: AppColors.primaryColor,
            fontWeight: FontWeight.w700,
            fontFamily: 'Black Sans',
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              16.h.verticalSpace,
              GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 1.4,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemCount: controller.expertiseItems.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return Obx(() {
                    final item = controller.expertiseItems[index];
                    final isSelected = controller.selectedIndexes.contains(index);
                    return GestureDetector(
                      onTap: () {
                        controller.toggleSelectedIndex(index);
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(
                            color: isSelected ? AppColors.primaryColor : AppColors.borderGrey,
                            width: 1.5.w,
                          ),
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              item.icon,
                              width: 42.w,
                              height: 42.h,
                              color: isSelected ? AppColors.primaryColor : AppColors.surfaceColor,
                            ),
                            SizedBox(height: 8.h),
                            Text(
                              item.title,
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                                fontFamily: 'Black Sans',
                                color: isSelected ? AppColors.primaryColor : AppColors.surfaceColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  });
                },
              ),

              32.h.verticalSpace,
              Obx(
                () => Utils.primaryButton(
                  context: context,
                  title: controller.isLoading.value ? null : 'Continue',
                  child: controller.isLoading.value
                      ? const CircularProgressIndicator(color: Colors.white)
                      : null,
                  onTap: () {
                    controller.submitExpertise();
                  },
                ),
              ),
              32.h.verticalSpace,
            ],
          ),
        ),
      ),
    );
  }
}
