import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lavishly/core/constants/app_colors.dart';
import 'package:lavishly/core/utils/utils.dart';
import 'package:get/get.dart';

import '../../controllers/expertise_controller.dart';

class ExpertiseView extends GetView<ExpertiseController> {
  const ExpertiseView({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        leading: Utils.backButton(),
        title: Text(
          'Expertise',
          style: textTheme.titleLarge?.copyWith(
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              16.h.verticalSpace,
              // Title Header
              Text(
                'Select Your Expertise',
                style: textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryColor,
                  fontFamily: 'Black Sans',
                ),
              ),
              8.h.verticalSpace,
              // Description / Onboarding instructions
              Text(
                'Choose one or more areas of expertise that best describe the professional services you offer. This helps us match you with the right clients.',
                style: textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
              24.h.verticalSpace,

              // Selection Grid
              GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 1.35,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemCount: controller.expertiseItems.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return Obx(() {
                    final item = controller.expertiseItems[index];
                    final isSelected = controller.selectedIndexes.contains(
                      index,
                    );
                    return GestureDetector(
                      onTap: () {
                        controller.toggleSelectedIndex(index);
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        curve: Curves.easeInOut,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.primaryColor.withValues(alpha: 0.08)
                              : AppColors.white,
                          border: Border.all(
                            color: isSelected
                                ? AppColors.primaryColor
                                : AppColors.borderGrey,
                            width: isSelected ? 2.w : 1.w,
                          ),
                          borderRadius: BorderRadius.circular(12.r),
                          boxShadow: [
                            BoxShadow(
                              color: isSelected
                                  ? AppColors.primaryColor.withValues(
                                      alpha: 0.12,
                                    )
                                  : Colors.black.withValues(alpha: 0.03),
                              blurRadius: isSelected ? 10.r : 6.r,
                              offset: Offset(0, 4.h),
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              item.icon,
                              width: 40.w,
                              height: 40.h,
                              color: isSelected
                                  ? AppColors.primaryColor
                                  : AppColors.primaryColor.withValues(
                                      alpha: 0.5,
                                    ),
                            ),
                            SizedBox(height: 8.h),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 8.w),
                              child: Text(
                                item.title,
                                textAlign: TextAlign.center,
                                style: textTheme.bodyMedium?.copyWith(
                                  fontWeight: isSelected
                                      ? FontWeight.w700
                                      : FontWeight.w600,
                                  fontFamily: 'Black Sans',
                                  color: isSelected
                                      ? AppColors.primaryColor
                                      : AppColors.black.withValues(alpha: 0.8),
                                ),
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
              // Submit button
              Obx(
                () => Utils.primaryButton(
                  context: context,
                  title: controller.isLoading.value ? null : 'Continue',
                  child: controller.isLoading.value
                      ? CircularProgressIndicator(
                          color: AppColors.backgroundColor,
                        )
                      : null,
                  onTap: () {
                    controller.submitExpertise();
                  },
                ),
              ),
              40.h.verticalSpace,
            ],
          ),
        ),
      ),
    );
  }
}
